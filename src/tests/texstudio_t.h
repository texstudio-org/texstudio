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

private:
    bool allTests;
    LatexCompleter::CompletionFlags gatherCompletionFlags();
};

#endif // TEXSTUDIOTEST_H
