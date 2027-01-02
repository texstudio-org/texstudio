# univie-ling-handout class
# Matthew Bertucci 2026/12/23 for v.2.13

#include:geometry
#include:graphicx
#include:fontenc
# loads T1 option of fontenc
#include:sourceserif
#include:sourcesans
#include:sourcecodepro
#include:translator
#include:caption
#include:ragged2e
#include:babel
#include:biblatex
# loads style=univie-ling option of biblatex
#include:array
#include:ifthen
#include:microtype
#include:csquotes
#include:url
#include:covington
#include:varioref
#include:prettyref
#include:iftex

#keyvals:\documentclass/univie-ling-handout#c
all#true,false
apa#true,false
beamerarticle#true,false
ltxtalkarticle#true,false
printframetitles#true,false
biblatex#true,false
breakevent#true,false
bwlogo#true,false
caption#true,false
cd=#german,english
covington#true,false
draftmark=#true,false,firstpage
firstpagination#true,false
foldmarks#true,false
fontenc={%<enc1,enc2,...%>}
fonts=#ps,otf,none
fontsize=%<size%>
landscape#true,false
microtype#true,false
papersize=%<size%>
polyglossia#true,false
pplogo#true,false
punchmarks#true,false
ref#true,false
sepeventdate#true,false
swaphead#true,false
totalpages#true,false
widesubtitle#true,false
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

#ifOption:beamerarticle
#include:beamerarticle
#endif
#ifOption:beamerarticle=true
#include:beamerarticle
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

#ifOption:fonts=otf
#include:fontspec
#endif

#ifOption:totalpages
#include:lastpage
#endif
#ifOption:totalpages=true
#include:lastpage
#endif

\hoDept{department%text}
\hoDept[English name%text]{German name%text}
\hoName{names}
\hoName[English names]{German names}
\hoShortName{short names}
\hoShortName[English names]{German names}
\hoFunction{function%text}
\hoFunction[English name%text]{German name%text}
\hoSecName{name%text}#*
\hoShortSecName{short name%text}#*
\hoSecFunction{function%text}#*
\hoSecFunction[English name%text]{German name%text}#*
\hoStreet{street%text}
\hoPostCode{postcode}
\hoLoc{location%text}
\hoLoc[English name%text]{German name%text}
\hoCountry{country}
\hoCountry[English name]{German name}
\hoPhone{phone number}
\hoFax{fax number}
\hoEMail{email%URL}#U
\hoUrl{URL}#U
\hoTitle{title%text}
\hoTitle[header%text]{title%text}
\hoTitlePrefix{prefix}#*
\hoSubtitle{subtitle%text}
\hoEvent{event%text}
\hoEvent[header%text]{event%text}
\hoEventLoc{location%text}
\hoEventLoc[header%text]{location%text}
\hoEventDate{date}
\hoEventDate[header%text]{date}
\hoDate{date}
\hoDate[header%text]{date}
\Bibheading{text}
\Expression{text}
\Meaning{text}
\Concept{text}
\weblink{URL}#U
\weblink{URL}[date]#U
\SetURLDate{date}
\urldate{date}

\aftertitle#S
\beforedate#S
\beforeevent#S
\beforeeventdate#S
\beforesubtitle#S
\beforetitle#S
\beforetitling#S
\eventline#S
\headeroffset#S
\heventtitlesep#S
\ifnoevent#S
\logopos#S
\lsoffset#S
\noeventfalse#S
\noeventtrue#S
\SemTag{tag}{content}#S
\titleline#S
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

# from style=univie-ling option of biblatex
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueeditor#true,false
#endkeyvals
\mkbibdateunified{arg1}{arg2}{arg3}#*
