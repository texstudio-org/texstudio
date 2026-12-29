#include "chatdelegate.h"
#include <QAbstractTextDocumentLayout>
#include <QApplication>
#include <QClipboard>
#include <QPainter>
#include <QTextCursor>
#include <QTextDocument>
#include <QToolTip>
#include <QStyleOptionButton>
#include <memory>
#include <qmath.h>
#include "utilsSystem.h"

namespace {
constexpr int bubbleHorizontalMargin = 10;
constexpr int bubbleVerticalMargin = 5;
constexpr int bubblePadding = 10;
constexpr int oppositeSideMargin = 50;
constexpr int buttonHeight = 24;
constexpr int buttonSpacing = 4;
constexpr int buttonWidth = 28;

bool isStatusSender(Sender sender)
{
    return sender == Sender::Tool || sender == Sender::Working;
}

void setDocumentText(QTextDocument &doc, const QString &text, Sender sender)
{
    // Tool arguments/results must not be interpreted as markdown.
    if (isStatusSender(sender)) {
        doc.setPlainText(text);
    } else {
        doc.setMarkdown(text);
    }
}

struct ChatLayout {
    QRect bubbleRect;
    QRect textRect;
    QRect copyButtonRect;
    QRect insertButtonRect;
    std::unique_ptr<QTextDocument> document;
};

ChatLayout layoutFor(const QStyleOptionViewItem &option, const QString &text, Sender sender)
{
    ChatLayout result;
    result.document = std::make_unique<QTextDocument>();
    result.bubbleRect = option.rect.adjusted(
        bubbleHorizontalMargin, bubbleVerticalMargin,
        -bubbleHorizontalMargin, -bubbleVerticalMargin);
    setDocumentText(*result.document, text, sender);
    result.document->setTextWidth(qMax(0, result.bubbleRect.width()
                                          - oppositeSideMargin - 2 * bubblePadding));

    const int buttonAreaHeight = buttonHeight + buttonSpacing;
    const int contentWidth = qCeil(result.document->idealWidth()) + 2 * bubblePadding;
    const int minimumButtonWidth = 2 * bubblePadding + 2 * buttonWidth + buttonSpacing;
    const int bubbleWidth = qMin(
        result.bubbleRect.width(),
        qMax(contentWidth, isStatusSender(sender) ? 0 : minimumButtonWidth));
    const int contentHeight = qCeil(result.document->size().height()) + 2 * bubblePadding;
    result.bubbleRect.setWidth(bubbleWidth);
    result.bubbleRect.setHeight(contentHeight
                                + (isStatusSender(sender) ? 0 : buttonAreaHeight));
    result.bubbleRect.moveLeft(sender == Sender::Me || sender == Sender::Error
                                   ? option.rect.left()
                                   : option.rect.left() + oppositeSideMargin);

    result.textRect = result.bubbleRect.adjusted(
        bubblePadding, bubblePadding, -bubblePadding, -bubblePadding);
    if (!isStatusSender(sender)) {
        const int buttonTop = result.bubbleRect.bottom() - bubblePadding - buttonHeight;
        result.copyButtonRect = QRect(
            result.bubbleRect.left() + bubblePadding, buttonTop, buttonWidth, buttonHeight);
        result.insertButtonRect = result.copyButtonRect.translated(buttonWidth + buttonSpacing, 0);
    }
    return result;
}

void drawButton(QPainter *painter, const QRect &rect, const QIcon &icon)
{
    QStyleOptionButton button;
    button.rect = rect;
    button.icon = icon;
    button.iconSize = QSize(16, 16);
    button.state = QStyle::State_Enabled | QStyle::State_Raised;
    QApplication::style()->drawControl(QStyle::CE_PushButton, &button, painter);
}
}

void ChatDelegate::paint(QPainter *painter, const QStyleOptionViewItem &option,
                         const QModelIndex &index) const
{
    const QString text = index.data(Qt::DisplayRole).toString();
    const Sender sender = static_cast<Sender>(index.data(Qt::UserRole).toInt());
    ChatLayout layout = layoutFor(option, text, sender);

    painter->save();
    painter->setRenderHint(QPainter::Antialiasing);

    const int pos1 = index.data(Qt::UserRole + 1).toInt();
    const int pos2 = index.data(Qt::UserRole + 2).toInt();
    if (pos1 > -1 && pos2 > 0) {
        QTextCursor cursor(layout.document.get());
        cursor.setPosition(pos1);
        cursor.setPosition(pos2, QTextCursor::KeepAnchor);
        QTextCharFormat selectFormat = cursor.charFormat();
        selectFormat.setBackground(Qt::blue);
        selectFormat.setForeground(Qt::white);
        cursor.setCharFormat(selectFormat);
    }

    if (sender == Sender::Me) {
        painter->setBrush(darkMode ? QColor(0x0078fe) : QColor(0xe1f5fe));
        painter->setPen(Qt::NoPen);
    } else if (sender == Sender::Them) {
        painter->setBrush(darkMode ? Qt::darkGray : QColor(0xe9e9eb));
        painter->setPen(Qt::NoPen);
    } else if (isStatusSender(sender)) {
        painter->setBrush(darkMode ? QColor(Qt::gray) : QColor(0xf5f5f5));
        painter->setPen(Qt::NoPen);
    } else {
        painter->setBrush(QColor(Qt::red));
        painter->setPen(Qt::NoPen);
    }

    painter->drawRoundedRect(layout.bubbleRect, 15, 15);
    painter->setPen(sender == Sender::Me ? Qt::white : Qt::black);
    painter->save();
    painter->translate(layout.textRect.topLeft());
    layout.document->drawContents(
        painter, QRect(0, 0, layout.textRect.width(), layout.textRect.height()));
    painter->restore();
    painter->restore();

    if (!isStatusSender(sender)) {
        painter->save();
        drawButton(painter, layout.copyButtonRect, getRealIcon("edit-copy"));
        drawButton(painter, layout.insertButtonRect, getRealIcon("download"));
        painter->restore();
    }
}

QSize ChatDelegate::sizeHint(const QStyleOptionViewItem &option,
                             const QModelIndex &index) const
{
    const Sender sender = static_cast<Sender>(index.data(Qt::UserRole).toInt());
    const ChatLayout layout = layoutFor(
        option, index.data(Qt::DisplayRole).toString(), sender);
    return QSize(option.rect.width(), layout.bubbleRect.height() + bubbleVerticalMargin);
}

bool ChatDelegate::editorEvent(QEvent *event, QAbstractItemModel *model,
                               const QStyleOptionViewItem &option,
                               const QModelIndex &index)
{
    const Sender sender = static_cast<Sender>(index.data(Qt::UserRole).toInt());
    if (isStatusSender(sender)) {
        return true;
    }
    if (event->type() == QEvent::MouseButtonDblClick) {
        return true;
    }

    const ChatLayout layout = layoutFor(
        option, index.data(Qt::DisplayRole).toString(), sender);

    if (event->type() == QEvent::MouseButtonPress) {
        auto *mouseEvent = static_cast<QMouseEvent *>(event);
        if (mouseEvent->button() == Qt::LeftButton) {
            if (layout.copyButtonRect.contains(mouseEvent->pos())
                || layout.insertButtonRect.contains(mouseEvent->pos())) {
                return true;
            }
            const int pos = getPositionFromClick(index, option.rect, mouseEvent->pos(), sender);
            resetCursorInAllRows(model);
            model->setData(index, pos, Qt::UserRole + 1);
            model->setData(index, -1, Qt::UserRole + 2);
            return true;
        }
    } else if (event->type() == QEvent::MouseMove) {
        auto *mouseEvent = static_cast<QMouseEvent *>(event);
        if (mouseEvent->buttons() & Qt::LeftButton) {
            if (layout.copyButtonRect.contains(mouseEvent->pos())
                || layout.insertButtonRect.contains(mouseEvent->pos())) {
                return true;
            }
            const int pos = getPositionFromClick(index, option.rect, mouseEvent->pos(), sender);
            model->setData(index, pos, Qt::UserRole + 2);
            return true;
        }
    } else if (event->type() == QEvent::MouseButtonRelease) {
        auto *mouseEvent = static_cast<QMouseEvent *>(event);
        if (mouseEvent->button() == Qt::LeftButton) {
            if (layout.copyButtonRect.contains(mouseEvent->pos())) {
                QApplication::clipboard()->setText(index.data(Qt::DisplayRole).toString());
                model->setData(index, -1, Qt::UserRole + 1);
                return true;
            }
            if (layout.insertButtonRect.contains(mouseEvent->pos())) {
                emit insertTextClicked(index);
                model->setData(index, -1, Qt::UserRole + 1);
                return true;
            }

            const int start = model->data(index, Qt::UserRole + 1).toInt();
            if (start > -1) {
                const int end = getPositionFromClick(
                    index, option.rect, mouseEvent->pos(), sender);
                model->setData(index, end, Qt::UserRole + 2);
            }
        }
    }
    return QStyledItemDelegate::editorEvent(event, model, option, index);
}

bool ChatDelegate::helpEvent(QHelpEvent *event, QAbstractItemView *view,
                             const QStyleOptionViewItem &option,
                             const QModelIndex &index)
{
    if (!event || !view) {
        return false;
    }
    const Sender sender = static_cast<Sender>(index.data(Qt::UserRole).toInt());
    if (isStatusSender(sender)) {
        return false;
    }

    if (event->type() == QEvent::ToolTip) {
        const ChatLayout layout = layoutFor(
            option, index.data(Qt::DisplayRole).toString(), sender);
        if (layout.copyButtonRect.contains(event->pos())) {
            QToolTip::showText(event->globalPos(), tr("Copy content to clipboard"));
            return true;
        }
        if (layout.insertButtonRect.contains(event->pos())) {
            QToolTip::showText(event->globalPos(), tr("Insert content into document"));
            return true;
        }
    }
    return QStyledItemDelegate::helpEvent(event, view, option, index);
}

int ChatDelegate::getPositionFromClick(const QModelIndex &index, const QRect rect,
                                       const QPoint &clickPos, const Sender sender) const
{
    QStyleOptionViewItem option;
    option.rect = rect;
    const ChatLayout layout = layoutFor(
        option, index.data(Qt::DisplayRole).toString(), sender);
    const QPoint point = clickPos - layout.textRect.topLeft();
    return layout.document->documentLayout()->hitTest(point, Qt::FuzzyHit);
}

/*!
 * \brief reset stored cursor positions in all indexes
 * \param model
 */
void ChatDelegate::resetCursorInAllRows(QAbstractItemModel *model)
{
    for (int row = 0; row < model->rowCount(); ++row) {
        const QModelIndex idx = model->index(row, 0);
        model->setData(idx, -1, Qt::UserRole + 1);
        model->setData(idx, -1, Qt::UserRole + 2);
    }
}
