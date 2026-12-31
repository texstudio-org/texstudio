#ifndef TEXSTUDIOTEST_H
#define TEXSTUDIOTEST_H

#include "mostQtHeaders.h"
#include "latexcompleter.h"
Q_DECLARE_METATYPE(LatexCompleter::CompletionFlags)
class TexStudioTest : public QObject
{
    Q_OBJECT
public:
    explicit TexStudioTest(bool executeAllTests) : allTests(executeAllTests) {};
private slots:
    void checkIncludes_data();
    void checkIncludes();
    void checkIncludesCached_data();
    void checkIncludesCached();
    void normalCompletion_data();
    void normalCompletion();
    void dragDropTexFileSource();
    void dockSpreadCheck();
    void docksToBeRaisedOfBothPanels();
    void dockMenuOpensSidePanel_data();
    void dockMenuOpensSidePanel();
    void staleMasterAfterIncludeRemoved_data();
    void staleMasterAfterIncludeRemoved();
    void staleCacheAfterDiscard();
    void structureViewAfterCommenting();
    void structureViewAfterExternalChange();
    void closeRootsOfProjectsWithSharedFiles();
    void openCachedSharedFile_data();
    void openCachedSharedFile();
    void commentOutSharedInclude();
    void closePartAfterOpeningCachedSharedFile();

private:
    bool allTests;
    LatexCompleter::CompletionFlags gatherCompletionFlags();
    static QString staleReferences();
    static void checkStructureView(QStringList &staleItems, QStringList &sectionTitles);
};

#endif // TEXSTUDIOTEST_H
