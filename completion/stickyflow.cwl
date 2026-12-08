# stickyflow package
# Matthew Bertucci 2026/12/02 for v1.0.0

#include:iftex
#include:luatex
#include:xcolor
#include:graphicx

\begin{sfl}#\pictureHighlight
\begin{sfl}[width]#\pictureHighlight
\end{sfl}

\sflinput{sfl file%file}
\sflinput[width]{sfl file%file}
\sflinput[width][json file%file]{sfl file%file}
\sflinput[width][json file%file][png file%file]{sfl file%file}

\sflhint
\sflhint[text]

\stickyflowblock{arg1}{arg2}{arg3}{arg4}#S
\stickyflowbox#S