# univie-ling-poster class
# Matthew Bertucci 2024/06/28 for v.2.6

#include:class-beamer
#include:etoolbox
#include:beamerposter
#include:amssymb
#include:fontenc
# loads T1 option of fontenc
#include:url
#include:translator
#include:tcolorbox
#include:caption
# loads justification=RaggedRight option of caption
#include:babel
#include:biblatex
# loads univie-ling option of biblatex
#include:array
#include:ifthen
#include:microtype
#include:csquotes
#include:covington
#include:prettyref
#include:tikzpagenodes
#include:tikzlibrarycalc
#include:isodate

#keyvals:\documentclass/univie-ling-poster#c
fonts=#ps,otf,none
fontsize=%<size%>
fontenc={%<enc1,enc2,...%>}
cd=#german,english
pagesize=#a0,a1,a2,a3,a4
portrait#true,false
smallmargins#true,false
scale=%<factor%>
polyglossia#true,false
all#true,false
apa#true,false
biblatex#true,false
caption#true,false
covington#true,false
microtype#true,false
ref#true,false
tcolorbox#true,false
draftmark#true,false
#endkeyvals

#ifOption:fonts=otf
#include:fontspec
#endif

#ifOption:polyglossia
#include:polyglossia
#include:fontspec
#endif
#ifOption:polyglossia=true
#include:polyglossia
#include:fontspec
#endif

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
\nptextcites(pre%text)(post%text)[pre]{bibid}[pre]{bibid}#*C
\nptextcites[pre]{bibid}[pre]{bibid}#*C
\nptextcites[pre][post]{bibid}[pre][post]{bibid}#*C
\nptextcites(pre%text)(post%text)[pre][post]{bibid}[pre][post]{bibid}#*C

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
\nptextcites(pre%text)(post%text)[pre]{bibid}[pre]{bibid}#*C
\nptextcites[pre]{bibid}[pre]{bibid}#*C
\nptextcites[pre][post]{bibid}[pre][post]{bibid}#*C
\nptextcites(pre%text)(post%text)[pre][post]{bibid}[pre][post]{bibid}#*C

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

\author[in footline]{in title}
\subtitle{text}
\department{name%text}

\eventtitle{text}
\eventlocation{location%text}
\eventdate{date}
\eventlogo{graphics%text}

\begin{bluebox}{title%text}
\end{bluebox}
\begin{redbox}{title%text}
\end{redbox}
\begin{greenbox}{title%text}
\end{greenbox}

\begin{blueframedbox}{title%text}
\end{blueframedbox}
\begin{redframedbox}{title%text}
\end{redframedbox}
\begin{greenframedbox}{title%text}
\end{greenframedbox}

\Expression{text}
\Concept{text}
\Meaning{text}

\Bibheading{title%text}

\restspace
\restspace[label]

\weblink{URL}#U
\weblink{URL}[date]#U
\SetURLDate{date}
\urldate{date}

# not documented
\headeroffset#*
\titleoffset#*
\beforetitling#*
\beforeevent#*
\beforetitle#*
\beforesubtitle#*
\aftertitle#*
\umbruch#*
\umbruch[length]#*
\lmoffset#*
\lsoffset#*
\titleindent#*
\restwidth#*
\leadingzero{arg}#S
\unitindent#*
\urlprefix#S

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

# from justification=RaggedRight option of caption
#include:ragged2e

# from style=univie-ling option of biblatex
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueeditor#true,false
#endkeyvals
\mkbibdateunified{arg1}{arg2}{arg3}#*
