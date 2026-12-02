#ifndef Header_Editor_Tab_Bar
#define Header_Editor_Tab_Bar

#include <QTabBar>
#include <QList>

class QMimeData;

class ChangeAwareTabBar : public QTabBar
{
	Q_OBJECT
public:
	explicit ChangeAwareTabBar(QWidget *parent = nullptr);
	void setMultiRow(bool enabled);
	bool multiRow() const { return m_multiRow; }
	int editorTabAt(const QPoint &point) const;
	QSize sizeHint() const override;
	QSize minimumSizeHint() const override;
	void scheduleRows();
	void setActive(bool active);

signals:
	void currentTabAboutToChange(int from, int to);
	void tabLeftClicked();
	void middleMouseButtonPressed(int tabNr);

protected:
	virtual void mousePressEvent(QMouseEvent *event);
	void mouseMoveEvent(QMouseEvent *event) override;
	void mouseReleaseEvent(QMouseEvent *event) override;
	bool eventFilter(QObject *object, QEvent *event) override;
#if QT_VERSION >= QT_VERSION_CHECK(6, 0, 0)
	void initStyleOption(QStyleOptionTab *option, int index) const override;
#else
	void initStyleOption(QStyleOptionTab *option, int index) const;
#endif
	void keyPressEvent(QKeyEvent *event) override;
	void wheelEvent(QWheelEvent *event) override;
	void paintEvent(QPaintEvent *event) override;
	void resizeEvent(QResizeEvent *event) override;
	void changeEvent(QEvent *event) override;
	void tabLayoutChange() override;
	void dragEnterEvent(QDragEnterEvent *event) override;
	void dragMoveEvent(QDragMoveEvent *event) override;
	void dropEvent(QDropEvent *event) override;

private slots:
	void rebuildRows();
	void syncSelection();
	void selectFromRow(int index);
	void aboutToSelectFromRow(int from, int to);
	void closeFromRow(int index);
	void contextMenuFromRow(const QPoint &point);
	void moveFromRow(int from, int to);

private:
	int availableWidth() const;
	QList<int> rowLengths() const;
	void updateCloseButtons();
	bool acceptsTabDrag(const QMimeData *mime, QObject *source) const;
	bool m_multiRow = false;
	bool m_active = true;
	bool m_rowsPending = false;
	bool m_draggingRow = false;
	int m_rowsHeight = 0;
	QList<ChangeAwareTabBar *> m_rows;
	ChangeAwareTabBar *m_wrappingParent = nullptr;
	int m_firstIndex = 0;
	bool m_tabPressed = false;
	QPoint m_pressPosition;
};

#endif // Header_Editor_Tab_Bar
