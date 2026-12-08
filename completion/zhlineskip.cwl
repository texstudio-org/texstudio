# zhlineskip package
# Matthew Bertucci 2026/12/01 for v1.1a

#include:kvoptions
#include:xintexpr
#include:etoolbox
#include:mathtools

#keyvals:\usepackage/zhlineskip#c
bodytextleadingratio=%<number%>
footnoteleadingratio=%<number%>
restoremathleading#true,false
MSWordLineSpacingMultiple=%<number%>
MSWordSinglespaceRatio=%<number%>
quiet
#endkeyvals

\DeclareRowwiseDisplayEnvironment{envname}
\RestoreMathEnvironmentLeading{envname}
\RestoreTextEnvironmentLeading{envname}
\SetMathEnvironmentSinglespace{factor}
\SetTextEnvironmentSinglespace{factor}
