
#ifndef QT_NO_DEBUG
#include "mostQtHeaders.h"
#include "latexeditorview_t.h"
#include "latexeditorview.h"
#include "latexeditorview_config.h"
#include "latexdocument.h"
#include "qdocumentcursor.h"
#include "qdocument.h"
#include "qeditor.h"
#include "testutil.h"
#include "editors.h"
#include "txstabwidget.h"
#include <QtTest/QtTest>
LatexEditorViewTest::LatexEditorViewTest(LatexEditorView* view): edView(view){}

void LatexEditorViewTest::displayNameForUI_data()
{
    QTest::addColumn<QString>("file");
    QTest::addColumn<QString>("otherFile");
    QTest::addColumn<bool>("hidden");
    QTest::addColumn<QString>("expected");
    QTest::newRow("unique") << "book/main.tex" << "slides/intro.tex" << false << "main.tex";
    QTest::newRow("one directory") << "book/main.tex" << "slides/main.tex" << false << "book/main.tex";
    QTest::newRow("shared directories") << "book/chapters/main.tex" << "slides/chapters/main.tex"
        << false << "book/chapters/main.tex";
    QTest::newRow("ampersands") << "book&notes/main&index.tex" << "slides/main&index.tex"
        << false << "book&&notes/main&&index.tex";
    QTest::newRow("hidden document") << "book/main.tex" << "slides/main.tex" << true << "main.tex";
    QTest::newRow("same path") << "book/main.tex" << "book/main.tex" << false << "main.tex";
}

void LatexEditorViewTest::displayNameForUI()
{
    QFETCH(QString, file);
    QFETCH(QString, otherFile);
    QFETCH(bool, hidden);
    QFETCH(QString, expected);
    // must be a reference: the view's global input binding keeps the config pointer
    LatexEditorViewConfig &config = *edView->getConfig();
    LatexDocuments documents;
    LatexDocument other;
    const QDir base(QDir::temp().absoluteFilePath("txs-display-names"));
    documents.addDocument(&other, hidden);
    LatexDocument doc;
    documents.addDocument(&doc);
    Editors editors;
    auto *tabs = new TxsTabWidget;
    editors.addTabWidget(tabs);
    LatexEditorView otherView(nullptr, &config, &other);
    otherView.editor->setFileName(base.absoluteFilePath(otherFile));
    other.setEditorView(&otherView);
    LatexEditorView view(nullptr, &config, &doc);
    view.editor->setFileName(base.absoluteFilePath(file));
    doc.setEditorView(&view);
    QCOMPARE(editors.displayNameForUI(&view), view.displayName().replace('&', "&&"));
    editors.addEditor(&view, false);
    if (!hidden) editors.addEditor(&otherView, false);
    QCOMPARE(editors.displayNameForUI(&view), QDir::toNativeSeparators(expected));
    QCOMPARE(tabs->tabText(0), editors.displayNameForUI(&view));
    if (!hidden) editors.removeEditor(&otherView);
    editors.removeEditor(&view);
}

void LatexEditorViewTest::displayNameForUIChanges()
{
    LatexEditorViewConfig &config = *edView->getConfig();
    LatexDocuments documents;
    LatexDocument other;
    const QDir base(QDir::temp().absoluteFilePath("txs-display-names"));
    LatexDocument doc;
    documents.addDocument(&doc);
    Editors editors;
    auto *tabs = new TxsTabWidget;
    editors.addTabWidget(tabs);
    LatexEditorView view(nullptr, &config, &doc);
    view.editor->setFileName(base.absoluteFilePath("book/main.tex"));
    doc.setEditorView(&view);
    editors.addEditor(&view, false);
    QCOMPARE(editors.displayNameForUI(&view), QString("main.tex"));
    documents.addDocument(&other);
    LatexEditorView otherView(nullptr, &config, &other);
    otherView.editor->setFileName(base.absoluteFilePath("slides/main.tex"));
    other.setEditorView(&otherView);
    editors.addEditor(&otherView, false);
    QCOMPARE(editors.displayNameForUI(&view), QDir::toNativeSeparators("book/main.tex"));
    QCOMPARE(tabs->tabText(0), editors.displayNameForUI(&view));
    QCOMPARE(tabs->tabText(1), QDir::toNativeSeparators("slides/main.tex"));
    view.editor->setReadOnly(true);
    QCOMPARE(tabs->tabText(0), editors.displayNameForUI(&view));
    view.editor->setReadOnly(false);
    otherView.editor->setFileName(base.absoluteFilePath("slides/intro.tex"));
    other.setEditorView(&otherView);
    editors.updateDisplayNames();
    QCOMPARE(tabs->tabText(1), QString("intro.tex"));
    QCOMPARE(editors.displayNameForUI(&view), QDir::toNativeSeparators("book/main.tex"));
    editors.removeEditor(&otherView);
    editors.updateDisplayNames();
    QCOMPARE(editors.displayNameForUI(&view), QDir::toNativeSeparators("book/main.tex"));

    // A later collision can require more of the path, but removing it must not shorten the label.
    otherView.editor->setFileName(base.absoluteFilePath("slides/book/main.tex"));
    other.setEditorView(&otherView);
    editors.addEditor(&otherView, false);
    const QString longerName = QDir::toNativeSeparators("txs-display-names/book/main.tex");
    QCOMPARE(editors.displayNameForUI(&view), longerName);
    editors.removeEditor(&otherView);
    editors.updateDisplayNames();
    QCOMPARE(editors.displayNameForUI(&view), longerName);
    QCOMPARE(tabs->tabText(0), longerName);
    QCOMPARE(editors.displayNameForUI(&otherView), QString("main.tex"));

    view.editor->setFileName(base.absoluteFilePath("book/intro.tex"));
    doc.setEditorView(&view);
    editors.updateDisplayNames();
    QCOMPARE(editors.displayNameForUI(&view), QString("intro.tex"));
    QCOMPARE(tabs->tabText(0), QString("intro.tex"));
    view.editor->setFileName(QString());
    doc.setEditorView(&view);
    editors.updateDisplayNames();
    const QString untitled = view.displayName().replace('&', "&&");
    QCOMPARE(editors.displayNameForUI(&view), untitled);
    QCOMPARE(tabs->tabText(0), untitled);
    editors.removeEditor(&view);
}

void LatexEditorViewTest::displayNameForUISplitEditors()
{
    LatexEditorViewConfig &config = *edView->getConfig();
    LatexDocuments documents;
    LatexDocument doc, other;
    documents.addDocument(&doc);
    documents.addDocument(&other);
    Editors editors;
    auto *left = new TxsTabWidget;
    auto *right = new TxsTabWidget;
    editors.addTabWidget(left);
    editors.addTabWidget(right);
    const QDir base(QDir::temp().absoluteFilePath("txs-display-names"));
    LatexEditorView view(nullptr, &config, &doc);
    view.editor->setFileName(base.absoluteFilePath("book/main.tex"));
    doc.setEditorView(&view);
    LatexEditorView otherView(nullptr, &config, &other);
    otherView.editor->setFileName(base.absoluteFilePath("slides/intro.tex"));
    other.setEditorView(&otherView);
    editors.addEditor(&view, false);
    editors.addEditor(&otherView, false);
    editors.moveToTabGroup(&otherView, 1, -1);
    QCOMPARE(left->count(), 1);
    QCOMPARE(right->count(), 1);
    QCOMPARE(left->tabText(0), QString("main.tex"));
    QCOMPARE(right->tabText(0), QString("intro.tex"));

    // A collision across panes must update both labels.
    otherView.editor->setFileName(base.absoluteFilePath("slides/main.tex"));
    other.setEditorView(&otherView);
    editors.updateDisplayNames();
    const QString bookName = QDir::toNativeSeparators("book/main.tex");
    const QString slidesName = QDir::toNativeSeparators("slides/main.tex");
    QCOMPARE(editors.displayNameForUI(&view), bookName);
    QCOMPARE(editors.displayNameForUI(&otherView), slidesName);
    QCOMPARE(left->tabText(0), bookName);
    QCOMPARE(right->tabText(0), slidesName);

    // Move both views between panes without changing their assigned names.
    editors.moveToTabGroup(&otherView, 0, -1);
    QCOMPARE(left->count(), 2);
    QCOMPARE(right->count(), 0);
    QCOMPARE(left->tabText(left->indexOf(&view)), bookName);
    QCOMPARE(left->tabText(left->indexOf(&otherView)), slidesName);
    editors.moveToTabGroup(&view, 1, -1);
    QCOMPARE(left->tabText(0), slidesName);
    QCOMPARE(right->tabText(0), bookName);
    QCOMPARE(editors.displayNameForUI(&view), bookName);
    QCOMPARE(editors.displayNameForUI(&otherView), slidesName);

    editors.removeEditor(&otherView);
    editors.updateDisplayNames();
    QCOMPARE(editors.displayNameForUI(&view), bookName);
    QCOMPARE(right->tabText(0), bookName);
    editors.removeEditor(&view);
}

void LatexEditorViewTest::insertHardLineBreaks_data(){
	QTest::addColumn<QString>("text");
	QTest::addColumn<int>("start");
	QTest::addColumn<int>("end");
	QTest::addColumn<int>("length");
	QTest::addColumn<QString>("newText");

	//-------------cursor without selection--------------
	QTest::newRow("one break in single line")
		<< "a\nhallo welt\nb"
		<< 1 << 1
		<< 5
		<< "a\nhallo\nwelt\nb";
	QTest::newRow("multiple breaks in single line")
		<< "a\nhallo welt miau x y z ping pong thing\nb"
		<< 1 << 1
		<< 5
		<< "a\nhallo\nwelt\nmiau\nx y z\nping\npong\nthing\nb";
	QTest::newRow("one break in multi lines")
		<< "a\nhallo welt\nb\nxyz\nc"
		<< 0 << 3
		<< 5
		<< "a\nhallo\nwelt\nb\nxyz\nc";
	QTest::newRow("multiple breaks in multiple lines")
		<< "hallo welt ilias ting ping 12 34\ntest test test 7 test test\nend"
		<< 0 << 1
		<< 5
		<< "hallo\nwelt\nilias\nting\nping\n12 34\ntest\ntest\ntest\n7\ntest\ntest\nend";
	QTest::newRow("long words")
		<< "hello world yipyip yeah\nabc def ghi ijk\nend"
		<< 0 << 1
		<< 5
		<< "hello\nworld\nyipyip\nyeah\nabc\ndef\nghi\nijk\nend";
	QTest::newRow("comments")
		<< "hello %world yipyip yeah\n%abc def ghi ijk\nend"
		<< 0 << 1
		<< 5
		<< "hello\n%world\n%yipyip\n%yeah\n%abc\n%def\n%ghi\n%ijk\nend";
	QTest::newRow("comments too long") //"x y z" is ok, "%x y z" not
		<< "hello x y z %x y z world a b c yipyip yeah\n%abc def ghi ijk\nend"
		<< 0 << 1
		<< 5
		<< "hello\nx y z\n%x y\n%z\n%world\n%a b\n%c\n%yipyip\n%yeah\n%abc\n%def\n%ghi\n%ijk\nend";
	QTest::newRow("comments and percent")
		<< "mui muo\\% mua muip abc %def ghi ijk\nend"
		<< 0 << 0
		<< 5
		<< "mui\nmuo\\%\nmua\nmuip\nabc\n%def\n%ghi\n%ijk\nend";

}
void LatexEditorViewTest::insertHardLineBreaks(){
	QFETCH(QString, text);
	QFETCH(int, start);
	QFETCH(int, end);
	QFETCH(int, length);
	QFETCH(QString, newText);

	edView->editor->setText(text, false);
	if (start==end)
		edView->editor->setCursor(edView->editor->document()->cursor(start,0,start,1));
	else
		edView->editor->setCursor(edView->editor->document()->cursor(start,0,end+1,0));
	edView->insertHardLineBreaks(length,false,false);
    edView->editor->document()->setLineEndingDirect(QDocument::Unix,true);
	QEQUAL(edView->editor->document()->text(), newText);

	if (start!=end) { //repeat with different cursor position
		edView->editor->setText(text, false);
		edView->editor->setCursor(edView->editor->document()->cursor(start,1,end,1));
		edView->insertHardLineBreaks(length, false, false);
        edView->editor->document()->setLineEndingDirect(QDocument::Unix,true);
		QEQUAL(edView->editor->document()->text(), newText);
	}
}
void LatexEditorViewTest::inMathEnvironment_data(){
	QTest::addColumn<QString>("text");
	QTest::addColumn<QString>("inmath");

	QTest::newRow("closed")
			<<  "a$bc$de\\[f\\]g"
            << "fftttffffttfff";

	QTest::newRow("open")
			<<  "xy$z"
			<< "ffftt";
}
void LatexEditorViewTest::inMathEnvironment(){
	QFETCH(QString, text);
	QFETCH(QString, inmath);
	edView->editor->setText(text);
    edView->document->startSyntaxChecker();
    
    edView->document->synChecker.waitForQueueProcess(); // wait for syntax checker to finish (as it runs in a parallel thread)

	QDocumentCursor c = edView->editor->document()->cursor(0,0);
	for (int i=0;i<inmath.size();i++) {
		c.setColumnNumber(i);
		bool posinmath = inmath.at(i) == 't';
		QEQUAL(edView->isInMathHighlighting(c), posinmath );
	}

}

#endif

