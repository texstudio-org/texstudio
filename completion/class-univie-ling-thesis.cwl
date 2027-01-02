# univie-ling-thesis class
# Matthew Bertucci 2026/12/23 for v.2.11

#include:class-scrreprt
#include:array
#include:translator
#include:fontenc
# loads T1 option of fontenc
#include:mathpazo
#include:sourcesans
#include:sourcecodepro
#include:url
#include:geometry
#include:setspace
#include:scrlayer-scrpage
#include:microtype
#include:csquotes
#include:graphicx
#include:covington
#include:caption
#include:ragged2e
#include:biblatex
# loads style=univie-ling option of biblatex
#include:varioref
#include:prettyref
#include:isodate

#keyvals:\documentclass/univie-ling-thesis#c
all#true,false
apa#true,false
biblatex#true,false
caption#true,false
covington#true,false
draftmark=#true,false,firstpage
fdegree#true,false
fontenc={%<enc1,enc2,...%>}
fonts=#ps,otf,none
microtype#true,false
pdfa#true,false
polyglossia#true,false
ref#true,false
titlepage=#true,false,external
#endkeyvals

#ifOption:apa
## loads style=apa and natbib=true options of biblatex
# from style=apa option of biblatex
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
\nptextcites(pre%text){bibid}{bibid}#*C
\nptextcites(pre%text)(post%text){bibid}{bibid}#*C
\nptextcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\nptextcites[pre%text]{bibid}[pre%text]{bibid}#*C
\nptextcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\nptextcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C

# from natbib=true option of biblatex
# from blx-natbib.def
\citet[prenote%text][postnote%text]{bibid}#C
\citet[postnote%text]{bibid}#C
\citet{bibid}#C
\citet*[prenote%text][postnote%text]{bibid}#C
\citet*[postnote%text]{bibid}#C
\citet*{bibid}#C
\citep[prenote%text][postnote%text]{bibid}#C
\citep[postnote%text]{bibid}#C
\citep{bibid}#C
\citep*[prenote%text][postnote%text]{bibid}#C
\citep*[postnote%text]{bibid}#C
\citep*{bibid}#C
\citealt[prenote%text][postnote%text]{bibid}#C
\citealt[postnote%text]{bibid}#C
\citealt{bibid}#C
\citealt*[prenote%text][postnote%text]{bibid}#C
\citealt*[postnote%text]{bibid}#C
\citealt*{bibid}#C
\citealp[prenote%text][postnote%text]{bibid}#C
\citealp[postnote%text]{bibid}#C
\citealp{bibid}#C
\citealp*[prenote%text][postnote%text]{bibid}#C
\citealp*[postnote%text]{bibid}#C
\citealp*{bibid}#C
\citeauthor[prenote%text][postnote%text]{bibid}#C
\citeauthor[postnote%text]{bibid}#C
\citeauthor{bibid}#C
\citeauthor*[prenote%text][postnote%text]{bibid}#C
\citeauthor*[postnote%text]{bibid}#C
\citeauthor*{bibid}#C
\citeyearpar[prenote%text][postnote%text]{bibid}#C
\citeyearpar[postnote%text]{bibid}#C
\citeyearpar{bibid}#C
\Citet[prenote%text][postnote%text]{bibid}#C
\Citet[postnote%text]{bibid}#C
\Citet{bibid}#C
\Citet*[prenote%text][postnote%text]{bibid}#C
\Citet*[postnote%text]{bibid}#C
\Citet*{bibid}#C
\Citep[prenote%text][postnote%text]{bibid}#C
\Citep[postnote%text]{bibid}#C
\Citep{bibid}#C
\Citep*[prenote%text][postnote%text]{bibid}#C
\Citep*[postnote%text]{bibid}#C
\Citep*{bibid}#C
\Citealt[prenote%text][postnote%text]{bibid}#C
\Citealt[postnote%text]{bibid}#C
\Citealt{bibid}#C
\Citealt*[prenote%text][postnote%text]{bibid}#C
\Citealt*[postnote%text]{bibid}#C
\Citealt*{bibid}#C
\Citealp[prenote%text][postnote%text]{bibid}#C
\Citealp[postnote%text]{bibid}#C
\Citealp{bibid}#C
\Citealp*[prenote%text][postnote%text]{bibid}#C
\Citealp*[postnote%text]{bibid}#C
\Citealp*{bibid}#C
\citefullauthor[prenote%text][postnote%text]{bibid}#C
\citefullauthor[postnote%text]{bibid}#C
\citefullauthor{bibid}#C
\Citefullauthor[prenote%text][postnote%text]{bibid}#C
\Citefullauthor[postnote%text]{bibid}#C
\Citefullauthor{bibid}#C
\citetext{text}
\defcitealias{bibid}{alias}
\citetalias{bibid}
\citepalias{bibid}
#endif
#ifOption:apa=true
## loads style=apa and natbib=true options of biblatex
# from style=apa option of biblatex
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
\nptextcites(pre%text){bibid}{bibid}#*C
\nptextcites(pre%text)(post%text){bibid}{bibid}#*C
\nptextcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\nptextcites[pre%text]{bibid}[pre%text]{bibid}#*C
\nptextcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\nptextcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C

# from natbib=true option of biblatex
# from blx-natbib.def
\citet[prenote%text][postnote%text]{bibid}#C
\citet[postnote%text]{bibid}#C
\citet{bibid}#C
\citet*[prenote%text][postnote%text]{bibid}#C
\citet*[postnote%text]{bibid}#C
\citet*{bibid}#C
\citep[prenote%text][postnote%text]{bibid}#C
\citep[postnote%text]{bibid}#C
\citep{bibid}#C
\citep*[prenote%text][postnote%text]{bibid}#C
\citep*[postnote%text]{bibid}#C
\citep*{bibid}#C
\citealt[prenote%text][postnote%text]{bibid}#C
\citealt[postnote%text]{bibid}#C
\citealt{bibid}#C
\citealt*[prenote%text][postnote%text]{bibid}#C
\citealt*[postnote%text]{bibid}#C
\citealt*{bibid}#C
\citealp[prenote%text][postnote%text]{bibid}#C
\citealp[postnote%text]{bibid}#C
\citealp{bibid}#C
\citealp*[prenote%text][postnote%text]{bibid}#C
\citealp*[postnote%text]{bibid}#C
\citealp*{bibid}#C
\citeauthor[prenote%text][postnote%text]{bibid}#C
\citeauthor[postnote%text]{bibid}#C
\citeauthor{bibid}#C
\citeauthor*[prenote%text][postnote%text]{bibid}#C
\citeauthor*[postnote%text]{bibid}#C
\citeauthor*{bibid}#C
\citeyearpar[prenote%text][postnote%text]{bibid}#C
\citeyearpar[postnote%text]{bibid}#C
\citeyearpar{bibid}#C
\Citet[prenote%text][postnote%text]{bibid}#C
\Citet[postnote%text]{bibid}#C
\Citet{bibid}#C
\Citet*[prenote%text][postnote%text]{bibid}#C
\Citet*[postnote%text]{bibid}#C
\Citet*{bibid}#C
\Citep[prenote%text][postnote%text]{bibid}#C
\Citep[postnote%text]{bibid}#C
\Citep{bibid}#C
\Citep*[prenote%text][postnote%text]{bibid}#C
\Citep*[postnote%text]{bibid}#C
\Citep*{bibid}#C
\Citealt[prenote%text][postnote%text]{bibid}#C
\Citealt[postnote%text]{bibid}#C
\Citealt{bibid}#C
\Citealt*[prenote%text][postnote%text]{bibid}#C
\Citealt*[postnote%text]{bibid}#C
\Citealt*{bibid}#C
\Citealp[prenote%text][postnote%text]{bibid}#C
\Citealp[postnote%text]{bibid}#C
\Citealp{bibid}#C
\Citealp*[prenote%text][postnote%text]{bibid}#C
\Citealp*[postnote%text]{bibid}#C
\Citealp*{bibid}#C
\citefullauthor[prenote%text][postnote%text]{bibid}#C
\citefullauthor[postnote%text]{bibid}#C
\citefullauthor{bibid}#C
\Citefullauthor[prenote%text][postnote%text]{bibid}#C
\Citefullauthor[postnote%text]{bibid}#C
\Citefullauthor{bibid}#C
\citetext{text}
\defcitealias{bibid}{alias}
\citetalias{bibid}
\citepalias{bibid}
#endif

#ifOption:draftmark
#include:draftwatermark
#endif
#ifOption:draftmark=true
#include:draftwatermark
#endif
#ifOption:draftmark=firstpage
#include:draftwatermark
#endif

#ifOption:polyglossia
#include:polyglossia
#include:fontspec
#endif
#ifOption:polyglossia=true
#include:polyglossia
#include:fontspec
#endif

#ifOption:pdfa
#include:pdfx
#endif
#ifOption:pdfa=true
#include:pdfx
#endif

#ifOption:fonts=otf
#include:fontspec
#endif

#ifOption:titlepage=external
#include:pdfpages
#endif

\studienkennzahl{degree program code}
\studienrichtung{field of study%text}
\thesistype{type%keyvals}
\volume{current}{total}
\supervisor{name}
\cosupervisor{name}
\degree{custom degree%text}
\makedeclaration
\Expression{text}
\Meaning{text}
\Concept{text}
\weblink{URL}#U
\weblink{URL}[date]#U
\SetURLDate{date}
\urldate{date}
\motto{text}
\motto[source%text]{text}
\mottosourceformat{arg}#*

#keyvals:\thesistype
magister
diplom
bachelor
master
diss
#endkeyvals

\footnumwidth#S
\lecsemshort#S
\lecsemverb#S
\maxfn#S
\origtableofcontents#S
\urlprefix#S
\SemTag{arg1}{arg2}#S

# from T1 option of fontenc
\DH#n
\dh#n
\dj#n
\DJ#n
\guillemetleft#n
\guillemetright#n
\guillemotleft#*n
\guillemotright#*n
\guilsinglleft#n
\guilsinglright#n
\Hwithstroke#n
\hwithstroke#n
\k{arg}#n
\NG#n
\ng#n
\quotedblbase#n
\quotesinglbase#n
\textogonekcentered{arg}#n
\textquotedbl#n
\th#n
\TH#n

# from style=univie-ling option of biblatex
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueeditor#true,false
#endkeyvals
\mkbibdateunified{arg1}{arg2}{arg3}#*
