#ifndef Header_TxStab_Widget
#define Header_TxStab_Widget

#include "mostQtHeaders.h"
#include "editortabbar.h"

class LatexEditorView;

class TxsTabWidget : public QTabWidget
{
	Q_OBJECT

public:
	explicit TxsTabWidget(QWidget *parent = 0);
	void moveTab(int from, int to);

	QList<LatexEditorView *> editors() const;
	bool containsEditor(LatexEditorView *edView) const;

	LatexEditorView *currentEditor() const;
	void setCurrentEditor(LatexEditorView *edView);
	LatexEditorView *editorAt(QPoint p);
	void setActive(bool active);
    void updateStyle();

	bool isEmpty() const;
	bool currentEditorViewIsFirst() const;
	bool currentEditorViewIsLast() const;

    void setInterfaceStyle(const QString style);
	void setMultiRow(bool enabled);
	void setTabToolTip(int index, const QString &text);

signals:
	void tabMoved(int from, int to);
	void tabBarContextMenuRequested(QPoint point);
	void editorAboutToChangeByTabClick(LatexEditorView *from, LatexEditorView *to);
	void closeEditorRequested(LatexEditorView *edView);
	void currentEditorChanged();
	void activationRequested();

public slots:
	void gotoNextDocument();
	void gotoPrevDocument();
	void gotoFirstDocument();
	void gotoLastDocument();

	// low level public functions
	void insertEditor(LatexEditorView *edView, int pos = -1 /*append*/, bool asCurrent = true);
	void removeEditor(LatexEditorView *edView);

protected:
	LatexEditorView *editorAt(int index);
	void connectEditor(LatexEditorView *edView);
	void disconnectEditor(LatexEditorView *edView);
	void updateTab(int index);
protected slots:
	void updateTabFromSender();

private slots:
	void currentTabAboutToChange(int from, int to);
    void onTabCloseRequest(int i);
	void forwardTabBarContextMenu(const QPoint &point);

private:
	bool m_active;
    QString interfaceStyle;
};
Q_DECLARE_METATYPE(TxsTabWidget *)


#endif // TXSTABWIDGET_H
