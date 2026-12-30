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
