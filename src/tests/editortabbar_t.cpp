#ifndef QT_NO_DEBUG
#include "editortabbar_t.h"
#include "editortabbar.h"
#include <QtTest>
#include <QTabWidget>
#include <QToolButton>
#include <QStyle>
#include <QProxyStyle>
#include <QStyleFactory>
#include <QStyleOption>

class CloseButtonStyle : public QProxyStyle
{
public:
    CloseButtonStyle() : QProxyStyle(QStyleFactory::create("Fusion")) {}
    mutable QHash<const QWidget *, bool> selected;
    void drawPrimitive(PrimitiveElement element, const QStyleOption *option,
                       QPainter *painter, const QWidget *widget = nullptr) const override
    {
        if (element == PE_IndicatorTabClose)
            selected[widget] = option->state.testFlag(State_Selected);
        QProxyStyle::drawPrimitive(element, option, painter, widget);
    }
};

class TestTabs : public QTabWidget
{
public:
    TestTabs()
    {
        setTabBar(new ChangeAwareTabBar);
        setDocumentMode(true);
        setTabsClosable(true);
        setMovable(true);
        for (int i = 0; i < 8; ++i)
            addTab(new QWidget, QString("document-%1.tex").arg(i));
        resize(480, 300);
    }
    ChangeAwareTabBar *bar() const { return static_cast<ChangeAwareTabBar *>(tabBar()); }
    QList<ChangeAwareTabBar *> rows() const
    {
        return bar()->findChildren<ChangeAwareTabBar *>(QString(), Qt::FindDirectChildrenOnly);
    }
};

static int selectedCloseButtons(const TestTabs &tabs, CloseButtonStyle &style)
{
    int selected = 0;
    int first = 0;
    for (auto *row : tabs.rows()) {
        for (int i = 0; i < row->count(); ++i) {
            QWidget *button = row->tabButton(i, QTabBar::RightSide);
            if (!button) button = row->tabButton(i, QTabBar::LeftSide);
            if (!button) continue;
            button->setStyle(&style);
            button->grab();
            if (style.selected.value(button)) {
                if (first + i != tabs.currentIndex()) return -1;
                ++selected;
            }
        }
        first += row->count();
    }
    return selected;
}

void EditorTabBarTest::selectedCloseButtonAcrossRows()
{
    CloseButtonStyle style;
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    QCOMPARE(selectedCloseButtons(tabs, style), 1);
    tabs.setCurrentIndex(tabs.rows().first()->count());
    QCOMPARE(selectedCloseButtons(tabs, style), 1);
    tabs.resize(260, 300);
    QTRY_VERIFY(tabs.rows().size() > 2);
    QCOMPARE(selectedCloseButtons(tabs, style), 1);
}

void EditorTabBarTest::selectedCloseButtonAcrossGroups()
{
    CloseButtonStyle style;
    TestTabs left, right;
    left.bar()->setMultiRow(true);
    right.bar()->setMultiRow(true);
    right.bar()->setActive(false);
    left.show();
    right.show();
    QTRY_VERIFY(left.rows().size() > 1 && right.rows().size() > 1);
    QCOMPARE(selectedCloseButtons(left, style), 1);
    QCOMPARE(selectedCloseButtons(right, style), 0);
    right.setCurrentIndex(right.rows().first()->count());
    left.bar()->setActive(false);
    right.bar()->setActive(true);
    QCOMPARE(selectedCloseButtons(left, style), 0);
    QCOMPARE(selectedCloseButtons(right, style), 1);
    left.bar()->setActive(true);
    right.bar()->setActive(false);
    QCOMPARE(selectedCloseButtons(left, style), 1);
    QCOMPARE(selectedCloseButtons(right, style), 0);
}

void EditorTabBarTest::draggingWithinRow()
{
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    auto *row = tabs.rows().first();
    QVERIFY(row->count() > 1);
    QWidget *page = tabs.widget(0);
    QSignalSpy moved(tabs.bar(), SIGNAL(tabMoved(int,int)));
    QTest::mousePress(row, Qt::LeftButton, Qt::NoModifier, row->tabRect(0).center());
    const QPoint target = row->tabRect(row->count() - 1).center();
    QMouseEvent move(QEvent::MouseMove, QPointF(target), Qt::NoButton, Qt::LeftButton, Qt::NoModifier);
    QApplication::sendEvent(row, &move);
    QVERIFY(!moved.isEmpty());
    QVERIFY(tabs.indexOf(page) > 0); // Reorder while dragging, rather than only on release.
    QTest::mouseRelease(row, Qt::LeftButton, Qt::NoModifier, target);
    QTRY_COMPARE(tabs.rows().first()->tabText(tabs.indexOf(page)), tabs.tabText(tabs.indexOf(page)));
    QCOMPARE(tabs.currentWidget(), page);
    QCOMPARE(tabs.rows().first()->currentIndex(), tabs.currentIndex());
}

void EditorTabBarTest::wrappingAndResizing()
{
    TestTabs tabs;
    QVERIFY(!tabs.bar()->multiRow());
    QVERIFY(tabs.bar()->usesScrollButtons());
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    QTRY_VERIFY(tabs.bar()->height() >= tabs.rows().size() * tabs.rows().first()->height());
    QVERIFY(!tabs.bar()->usesScrollButtons());
    for (auto *row : tabs.rows()) {
        QVERIFY(!row->usesScrollButtons());
        QVERIFY(row->geometry().bottom() < tabs.bar()->height());
        for (int i = 0; i < row->count(); ++i)
            QVERIFY(row->rect().contains(row->tabRect(i).center()));
    }
    QVERIFY(tabs.currentWidget()->mapTo(&tabs, QPoint()).y() >= tabs.bar()->geometry().bottom());
    const QString screenshot = qEnvironmentVariable("TXS_TAB_TEST_SCREENSHOT");
    if (!screenshot.isEmpty()) QVERIFY(tabs.grab().save(screenshot));
    tabs.resize(2400, 300);
    QTRY_COMPARE(tabs.rows().size(), 1);
    tabs.resize(260, 300);
    QTRY_VERIFY(tabs.rows().size() > 1);
    tabs.bar()->setMultiRow(false);
    QCOMPARE(tabs.rows().size(), 0);
    QVERIFY(tabs.bar()->usesScrollButtons());
    QCOMPARE(tabs.count(), 8);
}

void EditorTabBarTest::selectionClosingAndContextMenu()
{
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    auto *second = tabs.rows().at(1);
    const int firstOnSecondRow = tabs.rows().first()->count();
    QSignalSpy before(tabs.bar(), SIGNAL(currentTabAboutToChange(int,int)));
    QTest::mouseClick(second, Qt::LeftButton, Qt::NoModifier, second->tabRect(0).center());
    QCOMPARE(tabs.currentIndex(), firstOnSecondRow);
    QCOMPARE(before.last().at(0).toInt(), 0);
    QCOMPARE(before.last().at(1).toInt(), firstOnSecondRow);
    QTest::mouseClick(tabs.rows().first(), Qt::LeftButton, Qt::NoModifier,
                      tabs.rows().first()->tabRect(0).center());
    QCOMPARE(tabs.currentIndex(), 0);
    tabs.setCurrentIndex(firstOnSecondRow - 1);
    QTest::keyClick(tabs.rows().first(), Qt::Key_Right);
    QCOMPARE(tabs.currentIndex(), firstOnSecondRow);

    QSignalSpy close(tabs.bar(), SIGNAL(tabCloseRequested(int)));
    QWidget *closeButton = second->tabButton(0, QTabBar::RightSide);
    if (!closeButton) closeButton = second->tabButton(0, QTabBar::LeftSide);
    QVERIFY(closeButton);
    QTest::mouseClick(closeButton, Qt::LeftButton);
    QCOMPARE(close.count(), 1);
    QCOMPARE(close.first().first().toInt(), firstOnSecondRow);

    QSignalSpy context(tabs.bar(), SIGNAL(customContextMenuRequested(QPoint)));
    const QPoint local = second->tabRect(0).center();
    QVERIFY(QMetaObject::invokeMethod(second, "customContextMenuRequested", Q_ARG(QPoint, local)));
    QCOMPARE(context.count(), 1);
    QCOMPARE(tabs.bar()->editorTabAt(context.first().first().toPoint()), firstOnSecondRow);
}

void EditorTabBarTest::labelsAndMoving()
{
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    QWidget *page = tabs.widget(0);
    tabs.setTabText(0, "book/chapters/main.tex");
    tabs.setTabToolTip(0, "/project/book/chapters/main.tex");
    const QIcon icon = tabs.style()->standardIcon(QStyle::SP_FileIcon);
    tabs.setTabIcon(0, icon);
    QTRY_COMPARE(tabs.rows().first()->tabText(0), tabs.tabText(0));
    QCOMPARE(tabs.rows().first()->tabToolTip(0), tabs.tabToolTip(0));
    QCOMPARE(tabs.rows().first()->tabIcon(0).cacheKey(), icon.cacheKey());
    tabs.bar()->moveTab(0, tabs.count() - 1);
    QCOMPARE(tabs.widget(tabs.count() - 1), page);
    QTRY_COMPARE(tabs.rows().last()->tabText(tabs.rows().last()->count() - 1), QString("book/chapters/main.tex"));
    QCOMPARE(tabs.tabToolTip(tabs.count() - 1), QString("/project/book/chapters/main.tex"));
    QCOMPARE(tabs.tabIcon(tabs.count() - 1).cacheKey(), icon.cacheKey());
    QWidget *current = tabs.currentWidget();
    tabs.bar()->setMultiRow(false);
    QCOMPARE(tabs.currentWidget(), current);
    tabs.bar()->setMultiRow(true);
    QTRY_VERIFY(!tabs.rows().isEmpty());
    QCOMPARE(tabs.currentWidget(), current);
    while (tabs.count() > 1) {
        QWidget *removed = tabs.widget(tabs.count() - 1);
        tabs.removeTab(tabs.count() - 1);
        delete removed;
    }
    QTRY_COMPARE(tabs.rows().size(), 1);
    QCOMPARE(tabs.rows().first()->count(), 1);
}

void EditorTabBarTest::wheelNavigationAcrossRows()
{
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    const int boundary = tabs.rows().first()->count();
    auto wheel = [](QTabBar *row, int delta) {
        const QPoint point = row->tabRect(0).center();
        QWheelEvent event(QPointF(point), QPointF(row->mapToGlobal(point)), QPoint(), QPoint(0, delta),
                          Qt::NoButton, Qt::NoModifier, Qt::NoScrollPhase, false);
        QApplication::sendEvent(row, &event);
    };
    tabs.setCurrentIndex(boundary - 1);
    wheel(tabs.rows().first(), -120);
    QCOMPARE(tabs.currentIndex(), boundary);
    wheel(tabs.rows().at(1), 120);
    QCOMPARE(tabs.currentIndex(), boundary - 1);
    // Hovering another row must still navigate relative to the selected document.
    tabs.setCurrentIndex(tabs.count() - 1);
    wheel(tabs.rows().first(), 120);
    QCOMPARE(tabs.currentIndex(), tabs.count() - 2);
}

void EditorTabBarTest::clickingDisabledTab()
{
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    tabs.setTabEnabled(1, false);
    tabs.bar()->scheduleRows();
    QTRY_VERIFY(!tabs.rows().first()->isTabEnabled(1));
    tabs.setCurrentIndex(0);
    QSignalSpy before(tabs.bar(), SIGNAL(currentTabAboutToChange(int,int)));
    QSignalSpy changed(tabs.bar(), SIGNAL(currentChanged(int)));
    auto *row = tabs.rows().first();
    QTest::mouseClick(row, Qt::LeftButton, Qt::NoModifier, row->tabRect(1).center());
    QCOMPARE(tabs.currentIndex(), 0);
    QCOMPARE(before.count(), 0);
    QCOMPARE(changed.count(), 0);
}

void EditorTabBarTest::longLabelsFontsAndEmptyGroups()
{
    TestTabs tabs;
    tabs.bar()->setMultiRow(true);
    tabs.show();
    QTRY_VERIFY(tabs.rows().size() > 1);
    const int oldHeight = tabs.bar()->height();
    QFont larger = tabs.font();
    larger.setPointSize(24);
    tabs.setFont(larger);
    QTRY_VERIFY(tabs.bar()->height() > oldHeight);
    tabs.setLayoutDirection(Qt::RightToLeft);
    QTRY_VERIFY(tabs.rows().first()->layoutDirection() == Qt::RightToLeft);
    for (auto *row : tabs.rows()) {
        for (int i = 0; i < row->count(); ++i)
            QVERIFY(row->rect().contains(row->tabRect(i).center()));
    }
    while (tabs.count()) {
        QWidget *page = tabs.widget(0);
        tabs.removeTab(0);
        delete page;
    }
    QTRY_COMPARE(tabs.rows().size(), 0);
    tabs.addTab(new QWidget, QString(200, 'x'));
    QTRY_COMPARE(tabs.rows().size(), 1);
    auto *row = tabs.rows().first();
    QCOMPARE(row->count(), 1);
    QVERIFY(!row->usesScrollButtons());
    QVERIFY(row->tabRect(0).width() <= row->width());
}
#endif
