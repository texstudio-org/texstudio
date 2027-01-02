# se2thesis class
# Matthew Bertucci 2026/12/22 for v4.5.0

#include:graphicx
#include:translations
#include:class-scrbook
#include:se2colors
#include:se2fonts
#include:scrlayer-scrpage
#include:ifthen
#include:ntheorem
#include:tcolorbox
#include:array
#include:longtable
#include:booktabs

#keyvals:\documentclass/se2thesis#c
class=#scrreprt,scrbook
paper=#a4,b5
logofile={%<path-to-file%>}
logoalignment=#left,center,right
thesistype=#bachelor,bachelorproposal,master,masterproposal,phd,phdeng,phdphil,phdproposal
colormode=#cmyk,rgb,bw
#endkeyvals

#ifOption:class=scrartcl
#include:class-scrartcl
#endif
#ifOption:class=scrreprt
#include:class-scrreprt
#endif

\begin{abstract}[language]
\begin{acknowledgements}
\begin{acknowledgements}[language]
\end{acknowledgements}
\begin{aiusagetable}
\end{aiusagetable}
\begin{hyp}
\begin{hyp}[heading%text]
\end{hyp}
\begin{resq}
\begin{resq}[heading%text]
\end{resq}
\begin{summary}{label text%text}
\end{summary}

\advisor{name}
\aitool{name}
\aiusage{keyvals}
\authorshipDeclaration
\authorshipDeclaration[location]#*
\coadvisor{name}
\cosupervisor{name}
\degreeprogramme{programme-name}
\department{name}
\external{name}
\headingdot#*
\institute[short-name]{name}
\institute{name}
\location{name-of-town}
\matrnumber{matriculation-number}
\signatureBox[width]{signature-name}
\signatureBox{signature-name}
\summarybox{label text%text}{text}#*
\supervisor{name}
\version{version}
