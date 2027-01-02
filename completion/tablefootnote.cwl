# tablefootnote package
# Matthew Bertucci 12/22/2026 for v2.0a

#include:ltxcmds

#keyvals:\usepackage/tablefootnote#c
check
#endkeyvals

\tablefootnote{text}
\tablefootnote[number]{text}
\tfnprintnotes

\tablemakefntext{text}#S
\thetfnref#S
\thetfnorignumber#S
