# hgbreport class
# Matthew Bertucci 2023/02/13

#include:xifthen
#include:ifpdf
#include:class-report
#include:geometry
#include:hgb
#include:titling
#include:abstract
#include:hgbmath
#include:hgbalgo
#include:hgbheadings
#include:hgbabbrev
#include:hgblistings
#include:hgbbib

#keyvals:\documentclass/hgbreport#c
notitlepage
apa
# options passed to hgb class
english
german
smartquotes
noUpdateCheck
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
