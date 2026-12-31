#include "texstudio_t.h"

#include "testutil.h"
#include "texstudio.h"
#include <QtTest/QtTest>

extern Texstudio *txsInstance;

void TexStudioTest::checkIncludes_data(){
    if (!allTests){
        qDebug("skipped includes tests");
        return;
    }

    QTest::addColumn<QStringList>("files");
    QTest::addColumn<bool>("refPresent");

    QTest::newRow("simple")
        <<QStringList{QString(TESTDATADIR)+"/simple_document.tex"}<<false;
    QTest::newRow("top_with_two_level_include")
        <<QStringList{QString(TESTDATADIR)+"/top_with_two_level_include.tex"}<<true;
    QTest::newRow("top_with_two_level_include_as_second_file")
        <<QStringList{QString(TESTDATADIR)+"/included_level1.tex",QString(TESTDATADIR)+"/top_with_two_level_include.tex"}<<true;
    QTest::newRow("top_with_two_level_include_as_first_file")
        <<QStringList{QString(TESTDATADIR)+"/top_with_two_level_include.tex",QString(TESTDATADIR)+"/included_level1.tex"}<<true;
    QTest::newRow("top_with_subfile")
        <<QStringList{QString(TESTDATADIR)+"/top_with_subfile.tex"}<<false;
    QTest::newRow("subfile")
        <<QStringList{QString(TESTDATADIR)+"/subfile_level1.tex"}<<false;
    QTest::newRow("eqref")
        <<QStringList{QString(TESTDATADIR)+"/test_eqref.tex"}<<true;
    QTest::newRow("eqref via include")
        <<QStringList{QString(TESTDATADIR)+"/test_eqref_top.tex"}<<true;
    QTest::newRow("2 level include")
        <<QStringList{QString(TESTDATADIR)+"/top.tex",QString(TESTDATADIR)+"/a1.tex",QString(TESTDATADIR)+"/a2.tex"}<<false;
    QTest::newRow("2 level include, out of order")
        <<QStringList{QString(TESTDATADIR)+"/top.tex",QString(TESTDATADIR)+"/a2.tex",QString(TESTDATADIR)+"/a1.tex"}<<false;
    QTest::newRow("2 level include, buried package")
        <<QStringList{QString(TESTDATADIR)+"/included_level1a.tex",QString(TESTDATADIR)+"/included_level2a.tex",QString(TESTDATADIR)+"/top_buried_package.tex"}<<true;
    QTest::newRow("usercommands")
        <<QStringList{QString(TESTDATADIR)+"/usercommands.tex"}<<false;
}

void TexStudioTest::checkIncludes(){
    if (!allTests){
        qDebug("skipped includes tests");
        return;
    }
    QFETCH(QStringList, files);
    QFETCH(bool, refPresent);

    Texstudio *txs=txsInstance;

    // deactivate caching
    auto *conf=dynamic_cast<ConfigManager *>(ConfigManagerInterface::getInstance());
    bool cacheDocs=conf->cacheDocuments;
    conf->cacheDocuments=false;

    QList<LatexEditorView *> edViews;
    bool subfileTest=files.contains(QString(TESTDATADIR)+"/subfile_level1.tex");
    for(const QString &fn:files){
        LatexEditorView *edView=txs->load(fn);
        if(!edView){
            qDebug()<<"test file not found ! Skip !";
            return;
        }
        edViews<<edView;
        // check getListOfDocs
        QList<LatexDocument *> docs=edView->getDocument()->getListOfDocs();
        LatexDocument *rootDoc=edView->getDocument()->getRootDocument();
        QEQUAL(docs.contains(rootDoc),true);
        QList<LatexDocument *> childdocs=rootDoc->getListOfDocs(nullptr,true);
        QEQUAL(childdocs.contains(rootDoc) && !subfileTest,false);
        // check that all docs are present in both lists expcept rootDoc
        QEQUAL(childdocs.size()==(docs.size()-1) || subfileTest,true);
        for(LatexDocument *doc:docs){
            if(doc!=rootDoc)
                QEQUAL(childdocs.contains(doc),true);
        }

    }
    for(const LatexEditorView* edView:edViews){
        LatexDocument *doc=edView->getDocument();
        doc->synChecker.waitForQueueProcess(); // wait for syntax checker to finish (as it runs in a parallel thread)
    }

    LatexDocument *doc=edViews.last()->getDocument();
    bool synError=false;
    bool refFound=false;
    for(int i=0;i<doc->lineCount();i++){
        QDocumentLineHandle *dlh=doc->line(i).handle();
        QList<QFormatRange> formats=dlh->getOverlays(LatexEditorView::syntaxErrorFormat);
        if(!formats.isEmpty())
            synError=true;
        formats=dlh->getOverlays(LatexEditorView::referencePresentFormat);
        if(!formats.isEmpty())
            refFound=true;
    }
    // cache information
    conf->cacheDocuments=true;

    for(int i=0;i<files.size();++i){
        txs->fileClose();
    }
    // restore previous cache setting
    conf->cacheDocuments=cacheDocs;

    QEQUAL(synError,false);
    QEQUAL(refFound,refPresent);
}

void TexStudioTest::checkIncludesCached_data(){
    if (!allTests){
        qDebug("skipped includes tests");
        return;
    }

    QTest::addColumn<QStringList>("files");
    QTest::addColumn<bool>("refPresent");

    QTest::newRow("simple")
        <<QStringList{QString(TESTDATADIR)+"/simple_document.tex"}<<false;
    QTest::newRow("top_with_two_level_include")
        <<QStringList{QString(TESTDATADIR)+"/top_with_two_level_include.tex"}<<true;
    QTest::newRow("top_with_two_level_include_as_second_file")
        <<QStringList{QString(TESTDATADIR)+"/included_level1.tex",QString(TESTDATADIR)+"/top_with_two_level_include.tex"}<<true;
    QTest::newRow("top_with_two_level_include_as_first_file")
        <<QStringList{QString(TESTDATADIR)+"/top_with_two_level_include.tex",QString(TESTDATADIR)+"/included_level1.tex"}<<true;
    QTest::newRow("top_with_subfile")
        <<QStringList{QString(TESTDATADIR)+"/top_with_subfile.tex"}<<false;
    QTest::newRow("subfile")
        <<QStringList{QString(TESTDATADIR)+"/subfile_level1.tex"}<<false;
    QTest::newRow("eqref")
        <<QStringList{QString(TESTDATADIR)+"/test_eqref.tex"}<<true;
    QTest::newRow("eqref via include")
        <<QStringList{QString(TESTDATADIR)+"/test_eqref_top.tex"}<<true;
    QTest::newRow("2 level include")
        <<QStringList{QString(TESTDATADIR)+"/top.tex",QString(TESTDATADIR)+"/a1.tex",QString(TESTDATADIR)+"/a2.tex"}<<false;
    QTest::newRow("2 level include, out of order")
        <<QStringList{QString(TESTDATADIR)+"/top.tex",QString(TESTDATADIR)+"/a2.tex",QString(TESTDATADIR)+"/a1.tex"}<<false;
    QTest::newRow("2 level include, buried package")
        <<QStringList{QString(TESTDATADIR)+"/included_level1a.tex",QString(TESTDATADIR)+"/included_level2a.tex",QString(TESTDATADIR)+"/top_buried_package.tex"}<<true;
}

void TexStudioTest::checkIncludesCached(){
    if (!allTests){
        qDebug("skipped includes tests");
        return;
    }
    QFETCH(QStringList, files);
    QFETCH(bool, refPresent);

    Texstudio *txs=txsInstance;
    // used cached docs
    auto *conf=dynamic_cast<ConfigManager *>(ConfigManagerInterface::getInstance());
    bool cacheDocs=conf->cacheDocuments;
    conf->cacheDocuments=true;

    LatexEditorView *edView=nullptr;
    bool subfileTest=files.contains(QString(TESTDATADIR)+"/subfile_level1.tex");
    for(const QString &fn:files){
        edView=txs->load(fn);
        // check getListOfDocs
        QList<LatexDocument *> docs=edView->getDocument()->getListOfDocs();
        LatexDocument *rootDoc=edView->getDocument()->getRootDocument();
        QEQUAL(docs.contains(rootDoc),true);
        QList<LatexDocument *> childdocs=rootDoc->getListOfDocs(nullptr,true);
        QEQUAL(childdocs.contains(rootDoc) && !subfileTest,false);
        // check that all docs are present in both lists expcept rootDoc
        QEQUAL(childdocs.size()==(docs.size()-1) || subfileTest,true);
        for(LatexDocument *doc:docs){
            if(doc!=rootDoc)
                QEQUAL(childdocs.contains(doc),true);
        }
    }
    if(!edView){
        qDebug()<<"test file not found ! Skip !";
        return;
    }
    LatexDocument *doc=edView->getDocument();
    doc->synChecker.waitForQueueProcess(); // wait for syntax checker to finish (as it runs in a parallel thread)

    bool synError=false;
    bool refFound=false;
    for(int i=0;i<doc->lineCount();i++){
        QDocumentLineHandle *dlh=doc->line(i).handle();
        QList<QFormatRange> formats=dlh->getOverlays(LatexEditorView::syntaxErrorFormat);
        if(!formats.isEmpty())
            synError=true;
        formats=dlh->getOverlays(LatexEditorView::referencePresentFormat);
        if(!formats.isEmpty())
            refFound=true;
    }
    for(int i=0;i<files.size();++i){
        txs->fileClose();
    }
    // restore previous cache setting
    conf->cacheDocuments=cacheDocs;

    QEQUAL(synError,false);
    QEQUAL(refFound,refPresent);
}

void TexStudioTest::normalCompletion_data(){
    QTest::addColumn<QString>("text");
    QTest::addColumn<int>("line");
    QTest::addColumn<int>("column");
    QTest::addColumn<LatexCompleter::CompletionFlags>("flags");

    QTest::newRow("command") << QStringLiteral("\\be") << 0 << 3 << LatexCompleter::CompletionFlags();
    QTest::newRow("environment") << QStringLiteral("\\begin{doc") << 0 << 11 << LatexCompleter::CompletionFlags();
    QTest::newRow("ref") << QStringLiteral("\\label{test}\\ref{t") << 0 << 18 << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_REF);
    QTest::newRow("cite") << QStringLiteral("\\bibitem{test}\\cite{t") << 0 << int(QStringLiteral("\\bibitem{test}\\cite{t").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_CITE);
    //QTest::newRow("package") << QStringLiteral("\\usepackage{a") << 0 << int(QStringLiteral("\\usepackage{a").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_PACKAGE);
    //QTest::newRow("graphic") << QStringLiteral("\\usepackage{graphicx}\\includegraphics{f") << 0 << int(QStringLiteral("\\usepackage{graphicx}\\includegraphics{f").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_GRAPHIC);
    QTest::newRow("keyval_key") << QStringLiteral("\\usepackage{fancyvrb}\\fvset{f") << 0 << int(QStringLiteral("\\usepackage{fancyvrb}\\fvset{f").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_KEYVAL);
    QTest::newRow("keyval_valAfterEqual") << QStringLiteral("\\usepackage{fancyvrb}\\fvset{frame=") << 0 << int(QStringLiteral("\\usepackage{fancyvrb}\\fvset{frame=").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_KEYVAL);
    QTest::newRow("keyval_val") << QStringLiteral("\\usepackage{fancyvrb}\\fvset{frame=s") << 0 << int(QStringLiteral("\\usepackage{fancyvrb}\\fvset{frame=s").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_KEYVAL);
    QTest::newRow("keyval_keyAfterComma") << QStringLiteral("\\usepackage{fancyvrb}\\fvset{frame=s,") << 0 << int(QStringLiteral("\\usepackage{fancyvrb}\\fvset{frame=s,").size()) << LatexCompleter::CompletionFlags(LatexCompleter::CF_FORCE_KEYVAL);
}

void TexStudioTest::normalCompletion(){
    QFETCH(QString, text);
    QFETCH(int, line);
    QFETCH(int, column);
    QFETCH(LatexCompleter::CompletionFlags, flags);

    Texstudio *txs = txsInstance;
    QVERIFY2(txs, "The Texstudio instance must exist for completion tests");

    LatexEditorView *edView = txs->currentEditorView();
    if (!edView) {
        QVERIFY2(QMetaObject::invokeMethod(txs, "fileNewInternal", Qt::DirectConnection), "A new document should be created for completion tests");
        edView = txs->currentEditorView();
    }
    QVERIFY2(edView, "A LatexEditorView must be available for completion tests");
    QVERIFY2(edView->editor, "The editor should be created before invoking completion");

    edView->editor->setText(text, false);
    edView->editor->setCursor(edView->editor->document()->cursor(line, column));
    LatexEditorView::getCompleter()->close();
    QCoreApplication::processEvents();

    QVERIFY2(!LatexEditorView::getCompleter()->isVisible(), "The completer should start closed before invoking normal completion");
    QVERIFY2(QMetaObject::invokeMethod(txs, "normalCompletion", Qt::DirectConnection), "normalCompletion should be invokable");
    QCoreApplication::processEvents();
    QVERIFY2(LatexEditorView::getCompleter()->isVisible(), "normalCompletion should open the completion popup");
    QVERIFY2(LatexEditorView::getCompleter()->countWords() > 0, "normalCompletion should produce completion entries");
    QVERIFY2(gatherCompletionFlags() == flags, "normalCompletion should set the correct completion flags");
    LatexEditorView::getCompleter()->close();
}
/*!
 * \brief recreate the completion flags from the current configuration
 * Converts the current configuration into a set of completion flags that can be used to control the behavior of the completion engine.
 * \return
 */
LatexCompleter::CompletionFlags TexStudioTest::gatherCompletionFlags()
{
    LatexCompleter *completer = LatexEditorView::getCompleter();
    LatexCompleter::CompletionFlags flags;
    if(completer){
        if(completer->forcedCite)
            flags |= LatexCompleter::CF_FORCE_CITE;
        if(completer->forcedRef)
            flags |= LatexCompleter::CF_FORCE_REF;
        if(completer->forcedPackage)
            flags |= LatexCompleter::CF_FORCE_PACKAGE;
        if(completer->forcedGraphic)
            flags |= LatexCompleter::CF_FORCE_GRAPHIC;
        if(completer->forcedKeyval)
            flags |= LatexCompleter::CF_FORCE_KEYVAL;
        if(completer->forcedSpecialOption)
            flags |= LatexCompleter::CF_FORCE_SPECIALOPTION;
        if(completer->forcedLength)
            flags |= LatexCompleter::CF_FORCE_LENGTH;
    }
    return flags;
}

/*!
 * \brief check that dropped files are recognized as coming from the internal
 * file explorer only when the drag source is that widget (or its viewport),
 * see #4608 and #4644
 */
void TexStudioTest::dragDropTexFileSource()
{
    Texstudio *txs = txsInstance;
    QVERIFY2(txs, "The Texstudio instance must exist for drag/drop tests");
    QVERIFY2(txs->fileView, "The internal file explorer must exist for drag/drop tests");

    QVERIFY2(txs->isInternalFileExplorerDragSource(txs->fileView), "drag from the file explorer widget itself should be recognized as internal");
    QVERIFY2(txs->isInternalFileExplorerDragSource(txs->fileView->viewport()), "drag from the file explorer's viewport should be recognized as internal");
    QVERIFY2(!txs->isInternalFileExplorerDragSource(nullptr), "a drop without a source (e.g. from an external application) must not be recognized as internal");
    QVERIFY2(!txs->isInternalFileExplorerDragSource(txs), "a drag from an unrelated widget must not be recognized as internal");
}

/*!
 * \brief check that the start-up check for spread docks does not mistake hidden docks for spread ones
 * Otherwise the dock positions are reset at the next start, see #3869
 */
void TexStudioTest::dockSpreadCheck()
{
    Texstudio *txs = txsInstance;
    QVERIFY2(txs, "The Texstudio instance must exist for dock tests");
    QDockWidget *structureDock = txs->m_firstDockWidget;
    QVERIFY2(structureDock && txs->m_docksOrder.size() > 1, "The side panel docks must exist for dock tests");

    const QByteArray state = txs->saveState();
    auto setDocksVisible = [txs](bool visible) {
        foreach (QDockWidget *dw, txs->m_docksOrder)
            dw->setVisible(visible);
    };

    // all docks tabified, except for one which was moved to the right side
    structureDock->show();
    setDocksVisible(true);
    txs->resetDocks();
    txs->addDockWidget(Qt::RightDockWidgetArea, structureDock);
    const bool spreadWhenShown = txs->checkDockSpread();
    setDocksVisible(false);
    const bool spreadWhenLeftHidden = txs->checkDockSpread();
    structureDock->hide();
    const bool spreadWhenAllHidden = txs->checkDockSpread();

    // two docks on top of each other on the right side while the left side is hidden
    QDockWidget *secondDock = txs->m_docksOrder.first();
    structureDock->show();
    secondDock->show();
    txs->addDockWidget(Qt::RightDockWidgetArea, secondDock);
    const bool spreadWhenStackedRight = txs->checkDockSpread();

    // every dock on its own on the left side
    setDocksVisible(true);
    txs->addDockWidget(Qt::LeftDockWidgetArea, structureDock);
    foreach (QDockWidget *dw, txs->m_docksOrder)
        txs->addDockWidget(Qt::LeftDockWidgetArea, dw);
    const bool spreadWhenSpread = txs->checkDockSpread();
    txs->aiChatDockWidget->show(); // on the right side
    const bool spreadWhenAIChatShown = txs->checkDockSpread();

    // only two docks are shown, one below the other on the left side
    setDocksVisible(false);
    secondDock->show();
    const bool spreadWhenTwoShown = txs->checkDockSpread();
    setDocksVisible(true);
    txs->resetDocks();
    const bool spreadAfterReset = txs->checkDockSpread();

    txs->restoreState(state);

    QVERIFY2(!spreadWhenShown, "tabified docks are not spread");
    QVERIFY2(!spreadWhenLeftHidden, "docks are not spread when the left side panel is hidden");
    QVERIFY2(!spreadWhenAllHidden, "docks are not spread when all of them are hidden");
    QVERIFY2(!spreadWhenStackedRight, "docks placed on the right side are not spread when the left side panel is hidden");
    QVERIFY2(!spreadWhenTwoShown, "a few docks which are shown separately while the others are hidden are not spread");
    QVERIFY2(spreadWhenSpread, "docks which are all shown separately on the left side are spread");
    QVERIFY2(spreadWhenAIChatShown, "docks which are all shown separately on the left side are spread, even if the AI chat is shown on the right side");
    QVERIFY2(!spreadAfterReset, "docks are not spread after a reset");
}

/*!
 * \brief check that the selected docks of both side panels are remembered when both panels are hidden
 * Hiding the right side panel must not forget the selected dock of the left side panel
 */
void TexStudioTest::docksToBeRaisedOfBothPanels()
{
#if QT_VERSION < 0x060900
    QSKIP("the side panels are told apart with Qt 6.9 or later only");
#else
    Texstudio *txs = txsInstance;
    QVERIFY2(txs, "The Texstudio instance must exist for dock tests");
    QVERIFY2(txs->m_firstDockWidget && txs->m_docksOrder.size() > 1, "The side panel docks must exist for dock tests");

    const QByteArray state = txs->saveState();
    const QString oldDocksToBeRaised = txs->docksToBeRaised;
    QDockWidget *leftDock = txs->m_docksOrder.at(0);
    QDockWidget *rightDock = txs->m_docksOrder.at(1);

    txs->toggleDocks(true);
    txs->resetDocks();
    txs->addDockWidget(Qt::RightDockWidgetArea, rightDock);
    rightDock->show();
    leftDock->raise();
    QApplication::processEvents();

    txs->toggleDocks(false);
    txs->toggleAIDocks(false);
    const QStringList leftHiddenFirst = txs->docksToBeRaised.split("|");
    txs->toggleDocks(true);
    txs->toggleAIDocks(true);
    QApplication::processEvents();
    txs->toggleAIDocks(false);
    txs->toggleDocks(false);
    const QStringList rightHiddenFirst = txs->docksToBeRaised.split("|");

    txs->docksToBeRaised = oldDocksToBeRaised;
    txs->restoreState(state);

    const QStringList expected = {leftDock->objectName(), rightDock->objectName()};
    foreach (const QString &name, expected) {
        QVERIFY2(leftHiddenFirst.contains(name), qPrintable(name + " is not remembered when the left side panel is hidden first"));
        QVERIFY2(rightHiddenFirst.contains(name), qPrintable(name + " is not remembered when the right side panel is hidden first"));
    }
#endif
}

void TexStudioTest::dockMenuOpensSidePanel_data()
{
    QTest::addColumn<bool>("rightSide");

    QTest::newRow("left side panel") << false;
    QTest::newRow("right side panel") << true;
}

/*!
 * \brief check that the buttons of the side panels agree with the docks which are switched on in the menu
 * Switching a dock on opens its side panel, switching it off does not change the button
 */
void TexStudioTest::dockMenuOpensSidePanel()
{
    QFETCH(bool, rightSide);

    Texstudio *txs = txsInstance;
    QVERIFY2(txs, "The Texstudio instance must exist for dock tests");
    QVERIFY2(txs->m_firstDockWidget && !txs->m_docksOrder.isEmpty() && txs->aiChatDockWidget, "The side panel docks must exist for dock tests");

    QDockWidget *dock = rightSide ? txs->aiChatDockWidget : txs->m_docksOrder.first();
    QAction *button = rightSide ? txs->m_toggleAIDocksAction : txs->m_toggleDocksAction;
    QAction *otherButton = rightSide ? txs->m_toggleDocksAction : txs->m_toggleAIDocksAction;
    QAction *menuEntry = nullptr;
    foreach (QAction *act, txs->findChildren<QAction *>()) {
        if (act->objectName().contains("/dockview_") && act->data().toString() == dock->objectName())
            menuEntry = act;
    }
    QVERIFY2(menuEntry, "The dock must have a menu entry");

    const QByteArray state = txs->saveState();
    const QString oldDocksToBeRaised = txs->docksToBeRaised;
    const bool oldMenuEntryChecked = menuEntry->isChecked();
    const bool oldButtonChecked = button->isChecked();

    if (!oldMenuEntryChecked)
        menuEntry->trigger();
    button->setChecked(true);
    txs->resetDocks(); // another dock is on top on the left side
    txs->addDockWidget(Qt::RightDockWidgetArea, txs->aiChatDockWidget);
    QApplication::processEvents();
    const bool otherButtonChecked = otherButton->isChecked();

    // hide the side panel, then switch the dock off and on again
    button->setChecked(false);
    menuEntry->trigger();
    const bool checkedAfterOffWhenClosed = button->isChecked();
    menuEntry->trigger();
    QApplication::processEvents();
    const bool checkedAfterOnWhenClosed = button->isChecked();
    const bool onTopWhenClosed = dock->property("isVisible").toBool();

    // the same with an open side panel
    button->setChecked(true);
    menuEntry->trigger();
    const bool checkedAfterOffWhenOpen = button->isChecked();
    menuEntry->trigger();
    QApplication::processEvents();
    const bool checkedAfterOnWhenOpen = button->isChecked();
    const bool onTopWhenOpen = dock->property("isVisible").toBool();
    const bool otherButtonUnchanged = otherButton->isChecked() == otherButtonChecked;

    button->trigger();
    const bool hiddenAfterOneClick = dock->isHidden();

    if (menuEntry->isChecked() != oldMenuEntryChecked)
        menuEntry->trigger();
    button->setChecked(oldButtonChecked);
    txs->docksToBeRaised = oldDocksToBeRaised;
    txs->restoreState(state);

    QVERIFY2(!checkedAfterOffWhenClosed, "switching a dock off does not open the side panel");
    QVERIFY2(checkedAfterOnWhenClosed, "switching a dock on opens its side panel");
    QVERIFY2(onTopWhenClosed, "the dock is on top when its side panel was opened");
    QVERIFY2(checkedAfterOffWhenOpen, "switching a dock off does not close the side panel");
    QVERIFY2(checkedAfterOnWhenOpen, "the side panel stays open when a dock is switched on");
    QVERIFY2(onTopWhenOpen, "the dock is on top when it was switched on in an open side panel");
    QVERIFY2(otherButtonUnchanged, "the other side panel is not affected");
#if QT_VERSION >= 0x060900
    QVERIFY2(hiddenAfterOneClick, "one click on the button hides the dock");
#else
    Q_UNUSED(hiddenAfterOneClick)
#endif
}

namespace {

/*!
 * \brief isolated set of documents on disk
 * Closes the documents opened by a test and restores the changed settings.
 */
class TestProject
{
public:
    TestProject(Texstudio *txs, LatexDocuments &documents, Editors *editors, bool cache = false)
        : m_txs(txs), m_documents(documents), m_editors(editors),
          m_oldDocuments(documents.getDocuments()), m_oldEditor(editors->currentEditor())
    {
        m_conf = dynamic_cast<ConfigManager *>(ConfigManagerInterface::getInstance());
        m_oldCache = m_conf->cacheDocuments;
        m_oldAutoLoad = m_conf->autoLoadChildren;
        m_oldSingleDoc = m_conf->structureShowSingleDoc;
        m_oldCachingFolder = m_documents.getCachingFolder();
        m_conf->cacheDocuments = cache;
        m_conf->autoLoadChildren = true;
        m_conf->structureShowSingleDoc = false;
        m_documents.setCachingFolder(m_dir.filePath("cache"));
    }
    ~TestProject()
    {
        closeNewDocuments();
        m_conf->cacheDocuments = m_oldCache;
        m_conf->autoLoadChildren = m_oldAutoLoad;
        m_conf->structureShowSingleDoc = m_oldSingleDoc;
        m_documents.setCachingFolder(m_oldCachingFolder);
    }
    QString path(const QString &name) const { return m_dir.filePath(name + ".tex"); }
    void write(const QString &name, const QString &content)
    {
        QFile file(path(name));
        if (file.open(QIODevice::WriteOnly | QIODevice::Truncate))
            file.write(content.toUtf8());
    }
    void writeRoot(const QString &name, const QStringList &inputs)
    {
        QString content = "\\documentclass{article}\n\\begin{document}\n";
        for (const QString &input : inputs)
            content += "\\input{" + input + "}\n";
        write(name, content + "\\end{document}\n");
    }
    //! root documents root1..rootN with a private part ownN and two parts shared by all of them
    void writeSharedProjects(int count)
    {
        for (int i = 1; i <= count; ++i) {
            const QString nr = QString::number(i);
            writeRoot("root" + nr, {"own" + nr, "sharedA", "sharedB"});
            write("own" + nr, "See \\ref{a}.\n");
        }
        write("sharedA", "\\section{A}\\label{a}\n");
        write("sharedB", "Text.\n");
    }
    LatexEditorView *load(const QString &name) { return m_txs->load(path(name)); }

private:
    //! remove all documents which were not open before, without save dialogs
    void closeNewDocuments()
    {
        if (m_oldEditor)
            m_editors->setCurrentEditor(m_oldEditor);
        QList<LatexDocument *> newDocuments;
        for (LatexDocument *doc : m_documents.getDocuments()) {
            if (!m_oldDocuments.contains(doc))
                newDocuments << doc;
        }
        for (LatexDocument *doc : std::as_const(newDocuments)) {
            if (m_documents.documents.contains(doc))
                emit m_documents.aboutToDeleteDocument(doc);
        }
        for (LatexDocument *doc : std::as_const(newDocuments)) {
            m_documents.documents.removeAll(doc);
            m_documents.hiddenDocuments.removeAll(doc);
            // hidden documents keep their editor, which still watches the file
            delete doc->getEditorView();
            delete doc;
        }
    }

    Texstudio *m_txs;
    LatexDocuments &m_documents;
    Editors *m_editors;
    const QList<LatexDocument *> m_oldDocuments;
    LatexEditorView *const m_oldEditor;
    ConfigManager *m_conf;
    QTemporaryDir m_dir;
    QString m_oldCachingFolder;
    bool m_oldCache, m_oldAutoLoad, m_oldSingleDoc;
};

void discardInNextMessageBox()
{
    QTimer::singleShot(50, qApp, []() {
        for (QWidget *widget : QApplication::topLevelWidgets()) {
            QMessageBox *box = qobject_cast<QMessageBox *>(widget);
            if (box && box->isVisible())
                box->button(QMessageBox::Discard)->click();
        }
    });
}

} // namespace

#define TEST_PROJECT(name, ...) \
    TestProject name(txs, txs->documents, txs->editors, ##__VA_ARGS__)

/*!
 * \brief describe all references to deleted documents
 * Only compares pointers, deleted documents are never accessed.
 */
QString TexStudioTest::staleReferences()
{
    const QList<LatexDocument *> docs = txsInstance->documents.getDocuments();
    QStringList result;
    for (LatexDocument *doc : docs) {
        const QString name = doc->getFileInfo().fileName();
        if (doc->masterDocument && !docs.contains(doc->masterDocument))
            result << name + ": masterDocument";
        for (LatexDocument *child : std::as_const(doc->childDocs)) {
            if (!docs.contains(child))
                result << name + ": childDocs";
        }
        auto lst_ptr=doc->lp->projectDocuments.lock();
        if(lst_ptr){
            for (LatexDocument *elem : std::as_const(*lst_ptr)) {
                if (!docs.contains(elem))
                    result << name + ": projectDocuments";
            }
        }
    }
    result.removeDuplicates();
    return result.join(", ");
}

#define VERIFY_NO_STALE_REFERENCES() \
    do { \
        const QString stale = staleReferences(); \
        QVERIFY2(stale.isEmpty(), qPrintable("reference to deleted document in " + stale)); \
    } while (false)

/*!
 * \brief collect the texts of all structure view items which refer to deleted entries
 * and the titles of all shown sections
 */
void TexStudioTest::checkStructureView(QStringList &staleItems, QStringList &sectionTitles)
{
    QSet<StructureEntry *> entries;
    for (LatexDocument *doc : txsInstance->documents.getDocuments()) {
        for (StructureEntry *entry : doc->docStructure)
            entries.insert(entry);
    }
    QTreeWidgetItemIterator it(txsInstance->structureTreeWidget);
    for (; *it; ++it) {
        if (!(*it)->parent())
            continue; // document items
        StructureEntry *entry = (*it)->data(0, Qt::UserRole).value<StructureEntry *>();
        if (!entry)
            continue;
        if (!entries.contains(entry))
            staleItems << (*it)->text(0);
        else if (entry->type == StructureEntry::SE_SECTION && !entry->document->getFileName().isEmpty())
            sectionTitles << (*it)->text(0);
    }
}

void TexStudioTest::staleMasterAfterIncludeRemoved_data()
{
    QTest::addColumn<bool>("secondRoot");

    QTest::newRow("single root") << false;
    QTest::newRow("part included by second root") << true;
}

/*!
 * \brief remove an include, close the root and edit the formerly included file, see #4814
 */
void TexStudioTest::staleMasterAfterIncludeRemoved()
{
    QFETCH(bool, secondRoot);
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project);
    project.writeRoot("root", {"part"});
    project.writeRoot("other", {"part"});
    project.write("part", "Some text.\n");

    LatexEditorView *part = project.load("part");
    LatexEditorView *other = secondRoot ? project.load("other") : nullptr;
    LatexEditorView *root = project.load("root");
    QVERIFY(part && root && (!secondRoot || other));

    QDocumentCursor cursor = root->editor->document()->cursor(2, 0);
    cursor.movePosition(1, QDocumentCursor::EndOfLine, QDocumentCursor::KeepAnchor);
    cursor.removeSelectedText();
    txs->fileSave();
    txs->fileClose();
    VERIFY_NO_STALE_REFERENCES();
    if (secondRoot) {
        txs->editors->setCurrentEditor(other);
        txs->fileClose();
        VERIFY_NO_STALE_REFERENCES();
    }

    part->editor->setCursor(part->editor->document()->cursor(0, 0));
    part->editor->insertText("\\label{a}");
    QVERIFY(part->document->getRootDocument());
    VERIFY_NO_STALE_REFERENCES();
}

/*!
 * \brief close a root with discard and open a part of another project, see #4817
 */
void TexStudioTest::staleCacheAfterDiscard()
{
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project);
    project.writeSharedProjects(3);

    QVERIFY(project.load("root1"));
    QVERIFY(project.load("root2"));
    LatexEditorView *root3 = project.load("root3");
    QVERIFY(root3);
    // fill the cached lists
    for (LatexDocument *doc : txs->documents.getDocuments())
        doc->getListOfDocs();

    root3->editor->setCursor(root3->editor->document()->cursor(3, 0));
    root3->editor->insertText("x");
    discardInNextMessageBox();
    txs->fileClose();
    QVERIFY2(!txs->documents.findDocumentFromName(project.path("root3")), "root3 should be closed");
    VERIFY_NO_STALE_REFERENCES();

    QVERIFY(project.load("own2"));
    VERIFY_NO_STALE_REFERENCES();
}

/*!
 * \brief structure view must not keep removed sections, see #4821
 */
void TexStudioTest::structureViewAfterCommenting()
{
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project);
    QString content = "\\documentclass{article}\n\\begin{document}\n";
    for (int i = 1; i <= 5; ++i)
        content += QString("\\section{Section %1}\n").arg(i);
    project.write("many", content + "\\end{document}\n");

    const QVariant oldVisible = txs->structureDockWidget->property("isVisible");
    txs->structureDockWidget->setProperty("isVisible", true);
    QStringList staleItems, titles;
    checkStructureView(staleItems, titles);
    const int titlesBeforeTest = titles.size(); // open documents outside of tests

    LatexEditorView *many = project.load("many");
    QVERIFY(many);
    titles.clear();
    staleItems.clear();
    checkStructureView(staleItems, titles);
    const int titlesBefore = titles.size()-titlesBeforeTest;

    many->editor->selectAll();
    many->editor->toggleCommentSelection();
    titles.clear();
    checkStructureView(staleItems, titles);
    txs->structureDockWidget->setProperty("isVisible", oldVisible);

    QCOMPARE(titlesBefore, 5);
    QVERIFY2(staleItems.isEmpty(), qPrintable("outdated items: " + staleItems.join(", ")));
    QCOMPARE(titles.size()-titlesBeforeTest, 0);
}

/*!
 * \brief structure view of a background document must be updated after a reload, see #4822
 */
void TexStudioTest::structureViewAfterExternalChange()
{
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project);
    project.write("many", "\\section{Section 1}\n\\section{Section 2}\n");
    project.write("other", "Text.\n");

    const QVariant oldVisible = txs->structureDockWidget->property("isVisible");
    txs->structureDockWidget->setProperty("isVisible", true);
    QStringList staleItems, titles;
    checkStructureView(staleItems, titles);
    const int previousTitles=titles.size();
    LatexEditorView *many = project.load("many");
    LatexEditorView *other = project.load("other");
    QVERIFY(many && other);
    QCOMPARE(txs->documents.getCurrentDocument(), other->document);

    project.write("many", "\\section{Changed 1}\n\\section{Changed 2}\n");
    many->editor->reload();
    titles.clear();
    staleItems.clear();
    checkStructureView(staleItems, titles);
    txs->structureDockWidget->setProperty("isVisible", oldVisible);

    QVERIFY2(staleItems.isEmpty(), qPrintable("outdated items: " + staleItems.join(", ")));
    // remove previous titles from other open documents
    for(int i=0;i<previousTitles;++i){
        titles.removeFirst();
    }
    QCOMPARE(titles, QStringList({"Changed 1", "Changed 2"}));
}

/*!
 * \brief close two roots sharing files while a part of the first one stays open, see #4825
 */
void TexStudioTest::closeRootsOfProjectsWithSharedFiles()
{
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project);
    project.writeSharedProjects(2);

    LatexEditorView *root1 = project.load("root1");
    LatexEditorView *own1 = project.load("own1");
    LatexEditorView *root2 = project.load("root2");
    QVERIFY(root1 && own1 && root2);

    txs->editors->setCurrentEditor(root1);
    txs->fileClose();
    VERIFY_NO_STALE_REFERENCES();
    txs->editors->setCurrentEditor(root2);
    txs->fileClose();
    VERIFY_NO_STALE_REFERENCES();

    own1->editor->setCursor(own1->editor->document()->cursor(0, 0));
    own1->editor->insertText("more \\ref{b} text ");
    VERIFY_NO_STALE_REFERENCES();
}

void TexStudioTest::openCachedSharedFile_data()
{
    QTest::addColumn<bool>("closeRoot");

    QTest::newRow("close second root") << true;
    QTest::newRow("edit second root") << false;
}

/*!
 * \brief open a shared file which was loaded from the cache, see #4826
 */
void TexStudioTest::openCachedSharedFile()
{
    QFETCH(bool, closeRoot);
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project, true);
    project.writeSharedProjects(2);

    // fill the cache
    QVERIFY(project.load("root1"));
    QVERIFY(project.load("root2"));
    for (const QString &name : {QString("root1"), QString("root2")}) {
        txs->editors->setCurrentEditor(project.load(name));
        txs->fileClose();
    }

    LatexEditorView *root1 = project.load("root1");
    LatexEditorView *root2 = project.load("root2");
    QVERIFY(root1 && root2);
    LatexDocument *cached = txs->documents.findDocumentFromName(project.path("sharedA"));
    QVERIFY2(cached && cached->isIncompleteInMemory(), "shared file should be loaded from cache");

    LatexEditorView *shared = project.load("sharedA");
    QVERIFY(shared);
    VERIFY_NO_STALE_REFERENCES();
    QVERIFY(root1->document->childDocs.contains(shared->document));
    QVERIFY(root2->document->childDocs.contains(shared->document));

    txs->editors->setCurrentEditor(root2);
    if (closeRoot) {
        txs->fileClose();
    } else {
        root2->editor->setCursor(root2->editor->document()->cursor(0, 0));
        root2->editor->insertText("\\label{q}");
    }
    VERIFY_NO_STALE_REFERENCES();
}

/*!
 * \brief comment out the include of a file which is used by another open root as well
 */
void TexStudioTest::commentOutSharedInclude()
{
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project);
    project.writeSharedProjects(2);

    LatexEditorView *root1 = project.load("root1");
    QVERIFY(root1);
    QVERIFY(project.load("root2"));
    QVERIFY(project.load("own1"));

    txs->editors->setCurrentEditor(root1);
    root1->editor->setCursor(root1->editor->document()->cursor(4, 0));
    root1->editor->insertText("%");
    VERIFY_NO_STALE_REFERENCES();
}

/*!
 * \brief close a part of a hidden root after a shared file was loaded from the cache, see #4827
 */
void TexStudioTest::closePartAfterOpeningCachedSharedFile()
{
    Texstudio *txs = txsInstance;
    TEST_PROJECT(project, true);
    project.writeSharedProjects(2);

    // fill the cache
    QVERIFY(project.load("root1"));
    QVERIFY(project.load("root2"));
    for (const QString &name : {QString("root1"), QString("root2")}) {
        txs->editors->setCurrentEditor(project.load(name));
        txs->fileClose();
    }

    QVERIFY(project.load("root1"));
    LatexEditorView *root2 = project.load("root2");
    LatexEditorView *own2 = project.load("own2");
    QVERIFY(root2 && own2);
    txs->editors->setCurrentEditor(root2);
    txs->fileClose();
    QVERIFY(project.load("sharedA"));
    VERIFY_NO_STALE_REFERENCES();
    txs->editors->setCurrentEditor(own2);
    txs->fileClose();
    VERIFY_NO_STALE_REFERENCES();
}