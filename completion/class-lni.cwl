# lni class
# Matthew Bertucci 2025/02/09 for v2.0

#include:iftex
#include:cmap
#include:inputenc
#include:fontenc
# loads T1 option of fontenc
#include:babel
# loads english and ngerman options of babel
#include:newtxtext
#include:newtxmath
#include:newtxtt
#include:microtype
#include:etoolbox
#include:geometry
#include:csquotes
#include:amsmath
#include:etoolbox
#include:graphicx
#include:eso-pic
#include:grffile
#include:fancyhdr
#include:listings
#include:enumitem
#include:footmisc
#include:caption
#include:verbatim
#include:url
#include:xspace
#include:hyperref
#include:cleveref
#include:orcidlink
#include:hypcap
#include:authblk
#include:biblatex

#keyvals:\documentclass/lni#c
english
nocleveref
crop
runningheads
anonymous
# options passed to article class
a4paper
a5paper
b5paper
letterpaper
legalpaper
executivepaper
landscape
10pt
11pt
12pt
oneside
twoside
draft
final
titlepage
notitlepage
onecolumn
twocolumn
leqno
fleqn
openbib
#endkeyvals

#ifOption:crop
#include:crop
#endif

\andname#*
\anonymousfalse#S
\anonymoustrue#S
\author{name}{email}{ORCID}
\author[number]{name}{email}{ORCID}
\authorrunning{text}
\autofontsfalse#S
\autofontstrue#S
\begin{keywords}
\end{keywords}
\booksubtitle{subtitle%text}
\booktitle[short title%text]{title%text}
\booktitle{title%text}
\BPEL
\BPM
\BPMN
\cf
\cropfalse#S
\croptrue#S
\doihoffset#*
\doivoffset#*
\editor{%<name(s)%>}
\eg
\email{email address%URL}#U
\etal
\ie
\ifanonymous#S
\ifautofonts#S
\ifcrop#S
\ifkeywords#S
\iflnienglish#S
\ifnofonts#S
\ifnorunningheads#S
\ifoldfonts#S
\ifusecleveref#S
\ifusehyperref#S
\keywordsfalse#S
\keywordstrue#S
\lniabbrv{cmd}{abbrv}#*d
\lnidoi{DOI}
\lnienglishfalse#S
\lnienglishtrue#S
\lniinitialism{cmd}{text%plain}#d
\multiaffil{arg1}{arg2}{arg3}#S
\nofontsfalse#S
\nofontstrue#S
\norunningheadsfalse#S
\norunningheadstrue#S
\oldfontsfalse#S
\oldfontstrue#S
\oldsmall#S
\OMG
\orcid{ORCID}#*
\powerset#m
\startpage{number}
\subtitle{text}
\thisbottomragged#*
\title[short title%text]{text}
\UML
\useclevereffalse#S
\useclevereftrue#S
\usehyperreffalse#S
\usehyperreftrue#S
\yearofpublication{year}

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

# from ngerman option of babel
\captionsngerman#S
\datengerman#S
\extrasngerman#S
\noextrasngerman#S
\dq
\ntosstrue#*
\ntossfalse#*
\prefacename#*
\bibname#*
\chaptername#*
\enclname#*
\ccname#*
\headtoname#*
\pagename#*
\seename#*
\alsoname#*
\proofname#*
\glossaryname#*
\mdqon#*
\mdqoff#*
#repl:"a ä
#repl:"e ë
#repl:"i ï
#repl:"o ö
#repl:"u ü
#repl:"A Ä
#repl:"E Ë
#repl:"I Ï
#repl:"O Ö
#repl:"U Ü
#repl:"s ß
#repl:"z ß
#repl:"S SS
#repl:"Z SZ
#repl:"|
#repl:"= -
#repl:"~ -
#repl:""
#repl:"/ /
#repl:"` „
#repl:"' “
#repl:"< «
#repl:"> »

# from english option of babel
\captionsenglish#S
\dateenglish#S
\extrasenglish#S
\noextrasenglish#S
\englishhyphenmins#S
\britishhyphenmins#S
\americanhyphenmins#S

# from natbib=true option of biblatex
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
