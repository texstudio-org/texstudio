#include "editortabbar.h"
#include <QApplication>
#include <QDrag>
#include <QDropEvent>
#include <QMouseEvent>
#include <QKeyEvent>
#include <QMimeData>
#include <QSignalBlocker>
#include <QStylePainter>
#include <QStyleOptionTab>
#include <QTimer>
#include <QAbstractButton>

ChangeAwareTabBar::ChangeAwareTabBar(QWidget *parent) : QTabBar(parent)
{
	connect(this, SIGNAL(currentChanged(int)), this, SLOT(syncSelection()));
}

void ChangeAwareTabBar::setActive(bool active)
{
	if (m_active == active) return;
	m_active = active;
	syncSelection();
}

void ChangeAwareTabBar::updateCloseButtons()
{
	const auto side = static_cast<ButtonPosition>(style()->styleHint(QStyle::SH_TabBar_CloseButtonPosition, nullptr, this));
	for (int i = 0; i < count(); ++i) {
		if (QWidget *button = tabButton(i, side)) {
			button->installEventFilter(this);
			button->update();
		}
	}
}

bool ChangeAwareTabBar::eventFilter(QObject *object, QEvent *event)
{
	if (event->type() != QEvent::Paint) return QTabBar::eventFilter(object, event);
	auto *button = qobject_cast<QAbstractButton *>(object);
	if (!button) return QTabBar::eventFilter(object, event);
	const auto side = static_cast<ButtonPosition>(style()->styleHint(QStyle::SH_TabBar_CloseButtonPosition, nullptr, this));
	bool closeButton = false;
	for (int i = 0; i < count(); ++i) closeButton |= tabButton(i, side) == button;
	if (!closeButton) return QTabBar::eventFilter(object, event);
	// Qt's close buttons otherwise use the row-local selection.
	const ChangeAwareTabBar *owner = m_wrappingParent ? m_wrappingParent : this;
	const int selected = owner->currentIndex() - m_firstIndex;
	QStyleOption option;
	option.initFrom(button);
	option.state |= QStyle::State_AutoRaise;
	if (button->isEnabled() && button->underMouse() && !button->isChecked() && !button->isDown())
		option.state |= QStyle::State_Raised;
	if (button->isChecked()) option.state |= QStyle::State_On;
	if (button->isDown()) option.state |= QStyle::State_Sunken;
	if (owner->m_active && selected >= 0 && selected < count()
	        && (tabButton(selected, LeftSide) == button || tabButton(selected, RightSide) == button))
		option.state |= QStyle::State_Selected;
	QPainter painter(button);
	button->style()->drawPrimitive(QStyle::PE_IndicatorTabClose, &option, &painter, button);
	return true;
}

void ChangeAwareTabBar::setMultiRow(bool enabled)
{
	if (m_multiRow == enabled) return;
	m_multiRow = enabled;
	setUsesScrollButtons(!enabled);
	setAcceptDrops(enabled);
	if (!enabled) {
		qDeleteAll(m_rows);
		m_rows.clear();
		m_rowsHeight = 0;
		for (int i = 0; i < count(); ++i) {
			if (tabButton(i, LeftSide)) tabButton(i, LeftSide)->show();
			if (tabButton(i, RightSide)) tabButton(i, RightSide)->show();
		}
	}
	scheduleRows();
	updateGeometry();
	update();
}

int ChangeAwareTabBar::availableWidth() const
{
	const int frame = style()->pixelMetric(QStyle::PM_DefaultFrameWidth, nullptr, this);
	return qMax(1, parentWidget()->contentsRect().width() - 2 * frame);
}

QList<int> ChangeAwareTabBar::rowLengths() const
{
	QList<int> lengths;
	int used = 0;
	int length = 0;
	const int available = availableWidth();
	for (int i = 0; i < count(); ++i) {
		const int tabWidth = qMin(available, tabSizeHint(i).width());
		if (length && used + tabWidth > available) {
			lengths.append(length);
			used = 0;
			length = 0;
		}
		used += tabWidth;
		++length;
	}
	if (length) lengths.append(length);
	return lengths;
}

QSize ChangeAwareTabBar::sizeHint() const
{
	if (!m_multiRow) return QTabBar::sizeHint();
	return QSize(availableWidth(), rowLengths().size() * QTabBar::sizeHint().height());
}

QSize ChangeAwareTabBar::minimumSizeHint() const
{
	if (!m_multiRow) return QTabBar::minimumSizeHint();
	return QSize(0, sizeHint().height());
}

void ChangeAwareTabBar::scheduleRows()
{
	if (!m_multiRow || m_rowsPending) return;
	m_rowsPending = true;
	QTimer::singleShot(0, this, SLOT(rebuildRows()));
}

void ChangeAwareTabBar::rebuildRows()
{
	m_rowsPending = false;
	if (!m_multiRow || m_draggingRow) return;
	const QList<int> lengths = rowLengths();
	while (m_rows.size() > lengths.size()) {
		ChangeAwareTabBar *row = m_rows.takeLast();
		row->hide();
		row->deleteLater();
	}
	while (m_rows.size() < lengths.size()) {
		auto *row = new ChangeAwareTabBar(this);
		row->m_wrappingParent = this;
		row->setDocumentMode(documentMode());
		row->setDrawBase(false);
		row->setExpanding(false);
		row->setUsesScrollButtons(false);
		row->setElideMode(Qt::ElideRight);
		row->setContextMenuPolicy(Qt::CustomContextMenu);
		row->setAcceptDrops(true);
		connect(row, SIGNAL(currentChanged(int)), this, SLOT(selectFromRow(int)));
		connect(row, SIGNAL(currentTabAboutToChange(int,int)), this, SLOT(aboutToSelectFromRow(int,int)));
		connect(row, SIGNAL(tabLeftClicked()), this, SIGNAL(tabLeftClicked()));
		connect(row, SIGNAL(tabCloseRequested(int)), this, SLOT(closeFromRow(int)));
		connect(row, SIGNAL(customContextMenuRequested(QPoint)), this, SLOT(contextMenuFromRow(QPoint)));
		connect(row, SIGNAL(tabMoved(int,int)), this, SLOT(moveFromRow(int,int)));
		m_rows.append(row);
	}
	int first = 0;
	int y = 0;
	for (int r = 0; r < lengths.size(); ++r) {
		ChangeAwareTabBar *row = m_rows.at(r);
		const QSignalBlocker blocker(row);
		row->m_firstIndex = first;
		row->setShape(shape());
		row->setIconSize(iconSize());
		row->setTabsClosable(tabsClosable());
		row->setMovable(isMovable());
		while (row->count() > lengths.at(r)) row->removeTab(row->count() - 1);
		while (row->count() < lengths.at(r)) row->addTab(QString());
		for (int i = 0; i < row->count(); ++i) {
			row->setTabText(i, tabText(first + i));
			row->setTabIcon(i, tabIcon(first + i));
			row->setTabToolTip(i, tabToolTip(first + i));
			row->setTabEnabled(i, isTabEnabled(first + i));
		}
		const int height = row->sizeHint().height();
		row->setGeometry(0, y, availableWidth(), height);
		row->show();
		y += height;
		first += row->count();
	}
	// The canonical bar retains tab data and page ordering; only its rows are drawn.
	for (int i = 0; i < count(); ++i) {
		if (tabButton(i, LeftSide)) tabButton(i, LeftSide)->hide();
		if (tabButton(i, RightSide)) tabButton(i, RightSide)->hide();
	}
	syncSelection();
	if (y != m_rowsHeight) {
		m_rowsHeight = y;
		updateGeometry();
	}
}

void ChangeAwareTabBar::syncSelection()
{
	updateCloseButtons();
	for (ChangeAwareTabBar *row : m_rows) {
		const int local = currentIndex() - row->m_firstIndex;
		const QSignalBlocker blocker(row);
		if (local >= 0 && local < row->count()) row->setCurrentIndex(local);
		row->update();
		row->updateCloseButtons();
	}
}

void ChangeAwareTabBar::moveFromRow(int from, int to)
{
	auto *row = qobject_cast<ChangeAwareTabBar *>(sender());
	moveTab(row->m_firstIndex + from, row->m_firstIndex + to);
}

void ChangeAwareTabBar::selectFromRow(int index)
{
	auto *row = qobject_cast<ChangeAwareTabBar *>(sender());
	if (index >= 0) setCurrentIndex(row->m_firstIndex + index);
}

void ChangeAwareTabBar::aboutToSelectFromRow(int from, int to)
{
	Q_UNUSED(from)
	auto *row = qobject_cast<ChangeAwareTabBar *>(sender());
	const int index = row->m_firstIndex + to;
	if (!isTabEnabled(index)) return;
	emit currentTabAboutToChange(currentIndex(), index);
	// A row can retain a local selection while a different row is active.
	setCurrentIndex(index);
}

void ChangeAwareTabBar::closeFromRow(int index)
{
	auto *row = qobject_cast<ChangeAwareTabBar *>(sender());
	emit tabCloseRequested(row->m_firstIndex + index);
}

void ChangeAwareTabBar::contextMenuFromRow(const QPoint &point)
{
	auto *row = qobject_cast<ChangeAwareTabBar *>(sender());
	emit customContextMenuRequested(row->mapTo(this, point));
}

int ChangeAwareTabBar::editorTabAt(const QPoint &point) const
{
	if (!m_multiRow) return tabAt(point);
	for (ChangeAwareTabBar *row : m_rows) {
		if (!row->geometry().contains(point)) continue;
		const int index = row->tabAt(row->mapFrom(this, point));
		return index < 0 ? -1 : row->m_firstIndex + index;
	}
	return -1;
}

void ChangeAwareTabBar::initStyleOption(QStyleOptionTab *option, int index) const
{
	QTabBar::initStyleOption(option, index);
	if (!m_wrappingParent) return;
	const int selected = m_wrappingParent->currentIndex() - m_firstIndex;
	option->state &= ~(QStyle::State_Selected | QStyle::State_HasFocus);
	if (index == selected) {
		option->state |= QStyle::State_Selected;
		if (hasFocus() || m_wrappingParent->hasFocus()) option->state |= QStyle::State_HasFocus;
	}
	option->selectedPosition = QStyleOptionTab::NotAdjacent;
	if (selected >= 0 && selected < count()) {
		if (index == selected - 1) option->selectedPosition = QStyleOptionTab::NextIsSelected;
		else if (index == selected + 1) option->selectedPosition = QStyleOptionTab::PreviousIsSelected;
	}
}

void ChangeAwareTabBar::paintEvent(QPaintEvent *event)
{
	if (m_multiRow) return;
#if QT_VERSION < QT_VERSION_CHECK(6, 0, 0)
	// Qt 5's nonvirtual initStyleOption needs a fallback only for rows without the selection.
	const int selected = m_wrappingParent ? m_wrappingParent->currentIndex() - m_firstIndex : currentIndex();
	if (m_wrappingParent && (selected < 0 || selected >= count())) {
		QStylePainter painter(this);
		for (int i = 0; i < count(); ++i) {
			QStyleOptionTab option;
			initStyleOption(&option, i);
			painter.drawControl(QStyle::CE_TabBarTab, option);
		}
		return;
	}
#endif
	QTabBar::paintEvent(event);
}

void ChangeAwareTabBar::resizeEvent(QResizeEvent *event)
{
	QTabBar::resizeEvent(event);
	scheduleRows();
}

void ChangeAwareTabBar::changeEvent(QEvent *event)
{
	QTabBar::changeEvent(event);
	if (event->type() == QEvent::FontChange || event->type() == QEvent::StyleChange
	        || event->type() == QEvent::LayoutDirectionChange) scheduleRows();
}

void ChangeAwareTabBar::tabLayoutChange()
{
	QTabBar::tabLayoutChange();
	updateCloseButtons();
	scheduleRows();
}

static const char editorTabMimeType[] = "application/x-texstudio-editor-tab";

bool ChangeAwareTabBar::acceptsTabDrag(const QMimeData *mime, QObject *source) const
{
	auto *row = qobject_cast<ChangeAwareTabBar *>(source);
	const ChangeAwareTabBar *owner = m_wrappingParent ? m_wrappingParent : this;
	return mime->hasFormat(editorTabMimeType) && row && row->m_wrappingParent == owner;
}

void ChangeAwareTabBar::dragEnterEvent(QDragEnterEvent *event)
{
	if (acceptsTabDrag(event->mimeData(), event->source())) event->acceptProposedAction();
}

void ChangeAwareTabBar::dragMoveEvent(QDragMoveEvent *event)
{
	if (acceptsTabDrag(event->mimeData(), event->source())) event->acceptProposedAction();
}

void ChangeAwareTabBar::dropEvent(QDropEvent *event)
{
	if (!acceptsTabDrag(event->mimeData(), event->source())) return;
#if QT_VERSION >= QT_VERSION_CHECK(6, 0, 0)
	const QPoint point = event->position().toPoint();
#else
	const QPoint point = event->pos();
#endif
	ChangeAwareTabBar *owner = m_wrappingParent ? m_wrappingParent : this;
	int target = owner->editorTabAt(mapTo(owner, point));
	if (target < 0) target = m_wrappingParent ? m_firstIndex + count() - 1 : owner->count() - 1;
	const int from = event->mimeData()->data(editorTabMimeType).toInt();
	owner->moveTab(from, target);
	owner->scheduleRows();
	event->acceptProposedAction();
}

void ChangeAwareTabBar::mouseMoveEvent(QMouseEvent *event)
{
	if (!m_wrappingParent || !(event->buttons() & Qt::LeftButton) || !m_wrappingParent->isMovable()
	        || (event->pos().y() >= 0 && event->pos().y() < height())) {
		QTabBar::mouseMoveEvent(event);
		return;
	}
	if (!m_tabPressed
	        || (event->pos() - m_pressPosition).manhattanLength() < QApplication::startDragDistance()) return;
	auto *drag = new QDrag(this);
	auto *mime = new QMimeData;
	const int index = currentIndex();
	mime->setData(editorTabMimeType, QByteArray::number(m_firstIndex + index));
	drag->setMimeData(mime);
	drag->setPixmap(grab(tabRect(index)));
	drag->setHotSpot(QPoint(tabRect(index).width() / 2, tabRect(index).height() / 2));
	m_tabPressed = false;
	QMouseEvent release(QEvent::MouseButtonRelease, event->localPos(), Qt::LeftButton,
	        Qt::NoButton, event->modifiers());
	QTabBar::mouseReleaseEvent(&release);
	m_wrappingParent->m_draggingRow = true;
	drag->exec(Qt::MoveAction);
	m_wrappingParent->m_draggingRow = false;
	m_wrappingParent->scheduleRows();
	drag->deleteLater();
}

void ChangeAwareTabBar::mouseReleaseEvent(QMouseEvent *event)
{
	QTabBar::mouseReleaseEvent(event);
	if (m_wrappingParent && event->button() == Qt::LeftButton) {
		m_tabPressed = false;
		m_wrappingParent->m_draggingRow = false;
		m_wrappingParent->scheduleRows();
	}
}

void ChangeAwareTabBar::keyPressEvent(QKeyEvent *event)
{
	if (m_wrappingParent) m_wrappingParent->keyPressEvent(event);
	else QTabBar::keyPressEvent(event);
}

void ChangeAwareTabBar::wheelEvent(QWheelEvent *event)
{
	if (m_wrappingParent) m_wrappingParent->wheelEvent(event);
	else QTabBar::wheelEvent(event);
}

void ChangeAwareTabBar::mousePressEvent(QMouseEvent *event)
{
	if (m_multiRow) return;
	m_pressPosition = event->pos();
	const int index = tabAt(event->pos());
	m_tabPressed = event->button() == Qt::LeftButton && index >= 0 && isTabEnabled(index);
	if (m_wrappingParent && m_tabPressed && m_wrappingParent->isMovable())
		m_wrappingParent->m_draggingRow = true;
	if (event->button() == Qt::LeftButton) {
		if (index >= 0) {
			emit currentTabAboutToChange(currentIndex(), index);
		}
	}
	else if (event->button() == Qt::MiddleButton) {
		if (index >= 0) {
			emit middleMouseButtonPressed(index);
		}
        event->accept();
	}
	QTabBar::mousePressEvent(event);
	if (event->button() == Qt::LeftButton) {
		emit tabLeftClicked();
	}
}
