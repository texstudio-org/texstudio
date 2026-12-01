# framecite package
# Matthew Bertucci 2026/11/29 for v0.8

#include:etoolbox
#include:xspace

#keyvals:\usepackage/framecite#c
patchcite
nopatchcite
label=#margin,inline
rule=#always,auto,never
#endkeyvals

\fcite{bibid}#C
\fcite{bibid}[postnote%text]#C
\fcite[prenote%text]{bibid}#C
\fcite[prenote%text]{bibid}[postnote%text]#C
\fcite*{bibid}#C
\fcite*{bibid}[postnote%text]#C
\fcite*[prenote%text]{bibid}#C
\fcite*[prenote%text]{bibid}[postnote%text]#C
\fsource{bibid}#C
\fsource{bibid}[postnote%text]#C
\fsource[prenote%text]{bibid}#C
\fsource[prenote%text]{bibid}[postnote%text]#C
\fsource*{bibid}#C
\fsource*{bibid}[postnote%text]#C
\fsource*[prenote%text]{bibid}#C
\fsource*[prenote%text]{bibid}[postnote%text]#C

\ocite[prenote%text][postnote%text]{bibid}#*C
\ocite[postnote%text]{bibid}#*C
\ocite{bibid}#*C
\oparencite[prenote%text][postnote%text]{bibid}#*C
\oparencite[postnote%text]{bibid}#*C
\oparencite{bibid}#*C
\otextcite[prenote%text][postnote%text]{bibid}#*C
\otextcite[postnote%text]{bibid}#*C
\otextcite{bibid}#*C
