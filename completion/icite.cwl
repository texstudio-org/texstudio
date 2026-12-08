# icite package
# Matthew Bertucci 11/17/2021 for v1.3a

#include:xkeyval
#include:datatool
#include:usebib

\SetTitleStyle{style code}
\AuthorTitleDelim{delim}
\TitlePageDelim{delim}

\icite{bibid}#C
\icite{bibid}[csname]#C
\icite[post%text]{bibid}#C
\icite[post%text]{bibid}[csname]#C
\icite[pre%text][post%text]{bibid}#C
\icite[pre%text][post%text]{bibid}[csname]#C

\IndexSubtypeAs{subtype}{index name}