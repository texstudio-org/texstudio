# vowelchart package
# Matthew Bertucci 2026/11/29 for v1.1

#include:tikz
#include:contour
#include:tikzlibrarybackgrounds

\begin{vowelchart}#\pictureHighlight
\begin{vowelchart}[options%keyvals]#\pictureHighlight
\end{vowelchart}

\putcvowel[options%keyvals]{symbol}{n}
\putcvowel[options%keyvals]{symbol}{n}[node name]
\putcvowel{symbol}{n}
\putcvowel{symbol}{n}[node name]
\putdiphthong[TikZ keys]{label%plain}{h1}{v1}{h2}{v2}
\putdiphthong[TikZ keys]{label%plain}{h1}{v1}{h2}{v2}[node name]
\putdiphthong{label%plain}{h1}{v1}{h2}{v2}
\putdiphthong{label%plain}{h1}{v1}{h2}{v2}[node name]
\putipadiphthong[TikZ keys]{label%plain}{start}{end}
\putipadiphthong[TikZ keys]{label%plain}{start}{end}[node name]
\putipadiphthong{label%plain}{start}{end}
\putipadiphthong{label%plain}{start}{end}[node name]
\putipavowel[options%keyvals][label%plain]{IPA or X-SAMPA symbol}
\putipavowel[options%keyvals][label%plain]{IPA or X-SAMPA symbol}[node name]
\putipavowel[options%keyvals]{IPA or X-SAMPA symbol}
\putipavowel[options%keyvals]{IPA or X-SAMPA symbol}[node name]
\putipavowel{IPA or X-SAMPA symbol}
\putipavowel{IPA or X-SAMPA symbol}[node name]
\putvowel[options%keyvals]{symbol}{h}{v}
\putvowel[options%keyvals]{symbol}{h}{v}[node name]
\putvowel{symbol}{h}{v}
\putvowel{symbol}{h}{v}[node name]
\vowelchartarrow#L
\vowelchartdiphtie#*
\vowelchartdot#L
\vowelcharthead#L
\vowelchartlabels{options%keyvals}
\vowelchartline#L
\vowelchartset{options%keyvals}
\vowelhunit#L
\vowelvunit#L

vowelchartbg#B
vowelchartfg#B