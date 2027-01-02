# newfile package
# Matthew Bertucci 2026/12/24 for v1.0d

#include:verbatim

\newoutputstream{stream}
\newinputstream{stream}
\openoutputfile{file}{stream}
\closeoutputstream{stream}
\begin{writeverbatim}{stream}#V
\end{writeverbatim}
\addtostream{stream}{text}
\openinputfile{file}{stream}
\closeinputstream{stream}
\readstream{stream}
\readaline{stream}
\readverbatim{stream}
\readverbatim*{stream}
\verbatimfont{font cmds}
\numbervstream
\marginnumbervstream
\streamvnumfont{font cmds}
\plainvstream
