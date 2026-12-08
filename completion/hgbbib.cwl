# hgbbib package
# Matthew Bertucci 2023/02/13

#include:xifthen
#include:biblatex
#include:csquotes

#keyvals:\usepackage/hgbbib#c
apa
#endkeyvals

#ifOption:apa
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
apamaxprtauth=%<number%>
#endkeyvals
# from apa.bbx
\foreverunspace#*
\printtexte{text}#*
\printtexte[format]{text}#*
\maxprtauth#*
\apanum{num}#*
\mkdaterangeapalong{datetype}#*
\mkdaterangeapalongextra{datetype}#*
\begrelateddelimcommenton#*
\begrelateddelimreviewof#*
\begrelateddelimreprintfrom#*
\urldatecomma#*
# from apa.cbx
\apashortdash#*
\citeresetapa#*
\fullcitebib[prenote%text][postnote%text]{bibid}#*C
\fullcitebib[postnote%text]{bibid}#*C
\fullcitebib{bibid}#*C
\nptextcite[prenote%text][postnote%text]{bibid}#C
\nptextcite[postnote%text]{bibid}#C
\nptextcite{bibid}#C
\nptextcites{bibid}{bibid}#*C
\nptextcites(post%text){bibid}{bibid}#*C
\nptextcites(pre%text)(post%text){bibid}{bibid}#*C
\nptextcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\nptextcites[post%text]{bibid}[post%text]{bibid}#*C
\nptextcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\nptextcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
#endif

\AddBibFile{bib file}#*
\MakeBibliography
\MakeBibliography[nosplit]%|
\begin{bibhyphenation}#*
\end{bibhyphenation}#*
\mcite{bibid}{bibid}#C
\mcite(post%text){bibid}{bibid}#*C
\mcite(pre%text)(post%text){bibid}{bibid}#C
\mcite(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\mcite[post%text]{bibid}[post%text]{bibid}#*C
\mcite[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\mcite(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

# deprecated
\citenobr{bibid}#SC
\citenobr[postnote%text]{bibid}#SC
\citenobr[prenote%text][postnote%text]{bibid}#SC
