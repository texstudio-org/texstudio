# biblatex package, available from ctan
# commands for biblatex users
# tbraun, 19.08.2009
# dbitouze, 14.02.2012
# Matthew Bertucci 2026/08/18 for v3.22

#include:pdftexcmds
#include:etoolbox
#include:keyval
#include:kvoptions
#include:logreq
#include:ifthen
#include:url

\bibname
\biblistname

## 3.1 Package Options ##
#keyvals:\usepackage/biblatex#c
backend=#bibtex,bibtex8,biber
style=#authoryear,authortitle,alphabetic,numeric,alphabetic-verb,authortitle-comp,authortitle-ibid,authortitle-icomp,authortitle-tcomp,authortitle-terse,authortitle-ticomp,authoryear-comp,authoryear-ibid,authoryear-icomp,debug,draft,numeric-comp,numeric-verb,reading,verbose,verbose-ibid,verbose-inote,verbose-note,verbose-trad1,verbose-trad2,verbose-trad3
bibstyle=#authoryear,authortitle,numeric,alphabetic,verbose,reading,draft,debug
citestyle=#authoryear,authortitle,alphabetic,numeric,numeric-comp,numeric-verb,alphabetic-verb,authoryear-comp,authoryear-ibid,authoryear-icomp,authortitle-comp,authortitle-ibid,authortitle-icomp,authortitle-terse,authortitle-tcomp,authortitle-ticomp,verbose,verbose-ibid,verbose-note,verbose-inote,verbose-trad1,verbose-trad2,verbose-trad3,reading,draft,debug
natbib#true,false
mcite#true,false
casechanger=#auto,latex2e,expl3
datamodel=%<model%>
#endkeyvals

\BiblatexManualHyperrefOn#*
\BiblatexManualHyperrefOff#*

## 3.2 Global Customization ##
\ExecuteBibliographyOptions{options%keyvals}
\ExecuteBibliographyOptions[entrytype list]{options%keyvals}

#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
sorting=#nty,nyt,nyvt,anyt,anyvt,ynt,ydnt,none,debug
sortcase#true,false
sortupper#true,false
sortlocale=
sortcites#true,false
sortsets#true,false
pluralothers#true,false
maxnames=%<integer%>
minnames=%<integer%>
maxbibnames=%<integer%>
minbibnames=%<integer%>
maxcitenames=%<integer%>
mincitenames=%<integer%>
maxsortnames=%<integer%>
minsortnames=%<integer%>
maxitems=%<integer%>
minitems=%<integer%>
autocite=#plain,inline,footnote,superscript
autopunct#true,false
language=#autobib,autocite,auto
clearlang#true,false
autolang=#none,hyphen,other,other*,langname
langhook=#captions,extras
block=#none,space,par,nbpar,ragged
locallabelwidth#true,false
notetype=#foot+end,footonly,endonly
hyperref=#true,false,auto,manual
backref#true,false
backrefstyle=#none,three,two,two+,three+,all+
backrefsetstyle=#setonly,memonly,setormem,setandmem,memandset,setplusmem
backreffloats#true,false
indexing=#true,false,cite,bib
citepagerange=#normalized,2sq,3sqq,allsqq,compressed
loadfiles#true,false
refsection=#none,part,chapter,chapter+,section,section+,subsection,subsection+
refsegment=#none,part,chapter,chapter+,section,section+,subsection,subsection+
citereset=#none,part,chapter,chapter+,section,section+,subsection,subsection+
abbreviate#true,false
date=#year,short,long,terse,comp,ymd,iso
labeldate=#year,short,long,terse,comp,ymd,iso
eventdate=#year,short,long,terse,comp,ymd,iso
origdate=#year,short,long,terse,comp,ymd,iso
urldate=#year,short,long,terse,comp,ymd,iso
alldates=#year,short,long,terse,comp,iso
julian#true,false
gregorianstart=%<YYYY-MM-DD%>
datezeros#true,false
timezeros#true,false
timezones#true,false
seconds#true,false
dateabbrev#true,false
datecirca#true,false
dateuncertain#true,false
dateera=#astronomical,secular,christian
dateeraauto=%<integer%>
time=#12h,24h,24hcomp
labeltime=#12h,24h,24hcomp
eventtime=#12h,24h,24hcomp
origtime=#12h,24h,24hcomp
urltime=#12h,24h,24hcomp
alltimes=#12h,24h,24hcomp
dateusetime#true,false
labeldateusetime#true,false
eventdateusetime#true,false
origdateusetime#true,false
urldateusetime#true,false
alldatesusetime#true,false
defernumbers#true,false
punctfont#true,false
arxiv=#abs,ps,pdf,format
texencoding=
bibencoding=
safeinputenc#true,false
bibwarn#true,false
mincrossrefs=%<integer%>
minxrefs=%<integer%>
bibtexcaseprotection#true,false
isbn#true,false
url#true,false
doi#true,false
eprint#true,false
related#true,false
subentry#true,false
subentrycomp#true,false
dashed#true,false
mergedate=#false,minimum,basic,compact,maximum,true
ibidpage#true,false
citepages=#permit,suppress,omit,separate
strict#true,false
pagetracker=#true,false,page,spread
citecounter=#true,false,context
citetracker=#true,false,context,strict,constrict
ibidtracker=#true,false,context,strict,constrict
opcittracker=#true,false,context,strict,constrict
loccittracker=#true,false,context,strict,constrict
idemtracker=#true,false,context,strict,constrict
trackfloats#true,false
parentracker#true,false
maxparens=%<integer%>
giveninits#true,false
terseinits#true,false
labelalpha#true,false
maxalphanames=%<integer%>
minalphanames=%<integer%>
labelnumber#true,false
noroman#true,false
labeltitle#true,false
labeltitleyear#true,false
labeldateparts#true,false
singletitle#true,false
uniquetitle#true,false
uniquebaretitle#true,false
uniquework#true,false
uniqueprimaryauthor#true,false
uniquename=#true,false,init,full,allinit,allfull,mininit,minfull,minyearinit,minyearfull
uniquelist=#true,false,minyear
nohashothers#true,false
nosortothers#true,false
useauthor#true,false
useeditor#true,false
usetranslator#true,false
useprefix#true,false
indexing=#true,false,cite,bib
skipbib#true,false
skipbiblist#true,false
skiplab#true,false
dataonly#true,false
#endkeyvals

## 3.7 Data Annotations ##
\iffieldannotation{annotation}{true}{false}#*
\iffieldannotation[field]{annotation}{true}{false}#*
\iffieldannotation[field][annotation name]{annotation}{true}{false}#*
\ifitemannotation{annotation}{true}{false}#*
\ifitemannotation[field]{annotation}{true}{false}#*
\ifitemannotation[field][annotation name]{annotation}{true}{false}#*
\ifitemannotation[field][annotation name][item]{annotation}{true}{false}#*
\ifpartannotation{part}{annotation}{true}{false}#*
\ifpartannotation[field]{part}{annotation}{true}{false}#*
\ifpartannotation[field][annotation name]{part}{annotation}{true}{false}#*
\ifpartannotation[field][annotation name][item]{part}{annotation}{true}{false}#*
\ifdateannotation{datetype}{annotation}{true}{false}#*
\ifdateannotation[annotation name]{datetype}{annotation}{true}{false}#*
\hasfieldannotation{true}{false}#*
\hasfieldannotation[field]{true}{false}#*
\hasfieldannotation[field][annotation name]{true}{false}#*
\hasitemannotation{true}{false}#*
\hasitemannotation[field]{true}{false}#*
\hasitemannotation[field][annotation name]{true}{false}#*
\hasitemannotation[field][annotation name][item]{true}{false}#*
\haspartannotation{part}{true}{false}#*
\haspartannotation[field]{part}{true}{false}#*
\haspartannotation[field][annotation name]{part}{true}{false}#*
\haspartannotation[field][annotation name][item]{part}{true}{false}#*
\hasdateannotation{datetype}{true}{false}#*
\hasdateannotation[annotation name]{datetype}{true}{false}#*

\getfieldannotation#*
\getfieldannotation[field]#*
\getfieldannotation[field][annotation name]#*
\getitemannotation#*
\getitemannotation[field]#*
\getitemannotation[field][annotation name]#*
\getitemannotation[field][annotation name][item]#*
\getpartannotation{part}#*
\getpartannotation[field]{part}#*
\getpartannotation[field][annotation name]{part}#*
\getpartannotation[field][annotation name][item]{part}#*
\getdateannotation{datetype}#*
\getdateannotation[annotation name]{datetype}#*

## 3.8 Bibliography Commands ##
\addbibresource{bibliographic resource}#b
\addbibresource[options%keyvals]{bibliographic resource}#b
\addglobalbib{bibliographic resource}#b
\addglobalbib[options%keyvals]{bibliographic resource}#b
\addsectionbib{bibliographic resource}#b
\addsectionbib[options%keyvals]{bibliographic resource}#b

#keyvals:\addbibresource,\addglobalbib,\addsectionbib
bibencoding=
label=##l
location=#local,remote
type=#file
datatype=#bibtex,biblatexml
glob#true,false
#endkeyvals

\bibliography{bib files}

\printbibliography
\printbibliography[options%keyvals]

#keyvals:\printbibliography
env=%<name%>
heading=%<name%>
title=%<text%>
label=##l
block=#none,space,par,nbpar,ragged
prenote=%<name%>
postnote=%<name%>
section=%<integer%>
segment=%<integer%>
type=%<entrytype%>
nottype=%<entrytype%>
subtype=%<subtype%>
notsubtype=%<subtype%>
keyword=%<keyword%>
notkeyword=%<keyword%>
category=%<category%>
notcategory=%<category%>
filter=%<name%>
check=%<name%>
resetnumbers=
omitnumbers#true,false
locallabelwidth#true,false
noanchors#true,false
#endkeyvals

\bibbysection
\bibbysection[options%keyvals]
\bibbysegment
\bibbysegment[options%keyvals]
\bibbycategory
\bibbycategory[options%keyvals]

#keyvals:\bibbysection,\bibbysegment,\bibbycategory
env=%<name%>
heading=%<name%>
prenote=%<name%>
postnote=%<name%>
#endkeyvals

\printbibheading
\printbibheading[options%keyvals]

#keyvals:\printbibheading
heading=%<name%>
title=%<text%>
label=##l
#endkeyvals

\DeclarePrintbibliographyDefaults{options%keyvals}

#keyvals:\DeclarePrintbibliographyDefaults
env=%<name%>
heading=%<name%>
title=%<text%>
prenote=%<name%>
postnote=%<name%>
filter=%<name%>
#endkeyvals

\printbiblist{biblist}
\printbiblist[options%keyvals]{biblist}
\printshorthands
\printshorthands[options%keyvals]

#keyvals:\printbiblist,\printshorthands
env=%<name%>
heading=%<name%>
title=%<text%>
label=##l
block=#none,space,par,nbpar,ragged
prenote=%<name%>
postnote=%<name%>
section=%<integer%>
segment=%<integer%>
type=%<entrytype%>
nottype=%<entrytype%>
subtype=%<subtype%>
notsubtype=%<subtype%>
keyword=%<keyword%>
notkeyword=%<keyword%>
category=%<category%>
notcategory=%<category%>
filter=%<name%>
check=%<name%>
locallabelwidth#true,false
driver=
biblistfilter=
#endkeyvals

\begin{refsection}
\begin{refsection}[bib files]
\end{refsection}
\newrefsection
\newrefsection[bib files]
\endrefsection#*
\begin{refsegment}
\end{refsegment}
\newrefsegment
\endrefsegment#*
\therefsection#*
\therefsegment#*

\DeclareBibliographyCategory{category}
\addtocategory{category}{bibid}

\defbibenvironment{envname}{begdef}{enddef}{itemcode}
\defbibheading{name}{code}
\defbibheading{name}[title%text]{code}
\defbibnote{name}{text}
\defbibfilter{name}{expression}
\defbibcheck{name}{code}
\skipentry#*

\segment{integer}#*
\type{type}#*
\subtype{subtype}#*
\keyword{keyword}#*
\category{category}#*

\DeclareRefcontext{name}{options%keyvals}
\begin{refcontext}{name}
\begin{refcontext}[options%keyvals]{name}
\end{refcontext}
\newrefcontext{name}
\newrefcontext[options%keyvals]{name}
\localrefcontext{name}
\localrefcontext[options%keyvals]{name}
\endrefcontext#*
\assignrefcontextkeyws[options%keyvals]{keyword1,keyword2,...}#*
\assignrefcontextkeyws*[options%keyvals]{keyword1,keyword2,...}#*
\assignrefcontextcats[options%keyvals]{category1,category2,...}#*
\assignrefcontextcats*[options%keyvals]{category1,category2,...}#*
\assignrefcontextentries[options%keyvals]{entrykey1,entrykey2,...}#*
\assignrefcontextentries*[options%keyvals]{entrykey1,entrykey2,...}#*
\GenRefcontextData{keyvals}#*

#keyvals:\DeclareRefcontext,\begin{refcontext},\newrefcontext,\localrefcontext,\assignrefcontextkeyws,\assignrefcontextkeyws*,\assignrefcontextcats,\assignrefcontextcats*,\assignrefcontextentries,\assignrefcontextentries*,\GenRefcontextData
sorting=%<name%>
sortingnamekeytemplatename=%<name%>
uniquenametemplatename=%<name%>
labelalphanametemplatename=%<name%>
namehashtemplatename=%<name%>
nametemplates=%<name%>
labelprefix=%<string%>
#endkeyvals

#keyvals:\assignrefcontextkeyws,\assignrefcontextkeyws*,\assignrefcontextcats,\assignrefcontextcats*,\assignrefcontextentries,\assignrefcontextentries*
name=%<refcontextname%>
#endkeyvals

\defbibentryset{bibid}{key1,key2,...}

## 3.9 Citation Commands ##
\cite[prenote%text][postnote%text]{bibid}#C
\cite[postnote%text]{bibid}#C
\cite{bibid}#C
\Cite[prenote%text][postnote%text]{bibid}#C
\Cite[postnote%text]{bibid}#C
\Cite{bibid}#C

\parencite[prenote%text][postnote%text]{bibid}#C
\parencite[postnote%text]{bibid}#C
\parencite{bibid}#C
\Parencite[prenote%text][postnote%text]{bibid}#C
\Parencite[postnote%text]{bibid}#C
\Parencite{bibid}#C

\footcite[prenote%text][postnote%text]{bibid}#C
\footcite[postnote%text]{bibid}#C
\footcite{bibid}#C
\footcitetext[prenote%text][postnote%text]{bibid}#C
\footcitetext[postnote%text]{bibid}#C
\footcitetext{bibid}#C

\textcite[prenote%text][postnote%text]{bibid}#C
\textcite[postnote%text]{bibid}#C
\textcite{bibid}#C
\Textcite[prenote%text][postnote%text]{bibid}#C
\Textcite[postnote%text]{bibid}#C
\Textcite{bibid}#C

\smartcite[prenote%text][postnote%text]{bibid}#C
\smartcite[postnote%text]{bibid}#C
\smartcite{bibid}#C
\Smartcite[prenote%text][postnote%text]{bibid}#C
\Smartcite[postnote%text]{bibid}#C
\Smartcite{bibid}#C

\cite*[prenote%text][postnote%text]{bibid}#C
\cite*[postnote%text]{bibid}#C
\cite*{bibid}#C

\parencite*[prenote%text][postnote%text]{bibid}#C
\parencite*[postnote%text]{bibid}#C
\parencite*{bibid}#C

\supercite{bibid}#C

\cites{bibid}{bibid}#C
\cites(post%text){bibid}{bibid}#*C
\cites(pre%text)(post%text){bibid}{bibid}#C
\cites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\cites[post%text]{bibid}[post%text]{bibid}#*C
\cites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\cites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Cites{bibid}{bibid}#C
\Cites(post%text){bibid}{bibid}#*C
\Cites(pre%text)(post%text){bibid}{bibid}#C
\Cites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Cites[post%text]{bibid}[post%text]{bibid}#*C
\Cites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Cites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\parencites{bibid}{bibid}#C
\parencites(post%text){bibid}{bibid}#*C
\parencites(pre%text)(post%text){bibid}{bibid}#C
\parencites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\parencites[post%text]{bibid}[post%text]{bibid}#*C
\parencites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\parencites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Parencites{bibid}{bibid}#C
\Parencites(post%text){bibid}{bibid}#*C
\Parencites(pre%text)(post%text){bibid}{bibid}#C
\Parencites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Parencites[post%text]{bibid}[post%text]{bibid}#*C
\Parencites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Parencites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\footcites{bibid}{bibid}#C
\footcites(post%text){bibid}{bibid}#*C
\footcites(pre%text)(post%text){bibid}{bibid}#C
\footcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\footcites[post%text]{bibid}[post%text]{bibid}#*C
\footcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\footcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\footcitetexts{bibid}{bibid}#C
\footcitetexts(post%text){bibid}{bibid}#*C
\footcitetexts(pre%text)(post%text){bibid}{bibid}#C
\footcitetexts(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\footcitetexts[post%text]{bibid}[post%text]{bibid}#*C
\footcitetexts[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\footcitetexts(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\smartcites{bibid}{bibid}#C
\smartcites(post%text){bibid}{bibid}#*C
\smartcites(pre%text)(post%text){bibid}{bibid}#C
\smartcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\smartcites[post%text]{bibid}[post%text]{bibid}#*C
\smartcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\smartcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Smartcites{bibid}{bibid}#C
\Smartcites(post%text){bibid}{bibid}#*C
\Smartcites(pre%text)(post%text){bibid}{bibid}#C
\Smartcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Smartcites[post%text]{bibid}[post%text]{bibid}#*C
\Smartcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Smartcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\textcites{bibid}{bibid}#C
\textcites(post%text){bibid}{bibid}#*C
\textcites(pre%text)(post%text){bibid}{bibid}#C
\textcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\textcites[post%text]{bibid}[post%text]{bibid}#*C
\textcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\textcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Textcites{bibid}{bibid}#C
\Textcites(post%text){bibid}{bibid}#*C
\Textcites(pre%text)(post%text){bibid}{bibid}#C
\Textcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Textcites[post%text]{bibid}[post%text]{bibid}#*C
\Textcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Textcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\supercites{bibid}{bibid}#C
\supercites(post%text){bibid}{bibid}#*C
\supercites(pre%text)(post%text){bibid}{bibid}#C
\supercites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\supercites[post%text]{bibid}[post%text]{bibid}#*C
\supercites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\supercites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\autocite[prenote%text][postnote%text]{bibid}#C
\autocite[postnote%text]{bibid}#C
\autocite{bibid}#C
\Autocite[prenote%text][postnote%text]{bibid}#C
\Autocite[postnote%text]{bibid}#C
\Autocite{bibid}#C
\autocite*[prenote%text][postnote%text]{bibid}#C
\autocite*[postnote%text]{bibid}#C
\autocite*{bibid}#C
\Autocite*[prenote%text][postnote%text]{bibid}#C
\Autocite*[postnote%text]{bibid}#C
\Autocite*{bibid}#C

\autocites{bibid}{bibid}#C
\autocites(post%text){bibid}{bibid}#*C
\autocites(pre%text)(post%text){bibid}{bibid}#C
\autocites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\autocites[post%text]{bibid}[post%text]{bibid}#*C
\autocites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\autocites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Autocites{bibid}{bibid}#C
\Autocites(post%text){bibid}{bibid}#*C
\Autocites(pre%text)(post%text){bibid}{bibid}#C
\Autocites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Autocites[post%text]{bibid}[post%text]{bibid}#*C
\Autocites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Autocites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\citeauthor[prenote%text][postnote%text]{bibid}#C
\citeauthor[postnote%text]{bibid}#C
\citeauthor{bibid}#C
\Citeauthor[prenote%text][postnote%text]{bibid}#C
\Citeauthor[postnote%text]{bibid}#C
\Citeauthor{bibid}#C
\citeauthor*[prenote%text][postnote%text]{bibid}#C
\citeauthor*[postnote%text]{bibid}#C
\citeauthor*{bibid}#C
\Citeauthor*[prenote%text][postnote%text]{bibid}#C
\Citeauthor*[postnote%text]{bibid}#C
\Citeauthor*{bibid}#C

\citetitle[prenote%text][postnote%text]{bibid}#C
\citetitle[postnote%text]{bibid}#C
\citetitle{bibid}#C
\citetitle*[prenote%text][postnote%text]{bibid}#C
\citetitle*[postnote%text]{bibid}#C
\citetitle*{bibid}#C

\Citetitle[prenote%text][postnote%text]{bibid}#C
\Citetitle[postnote%text]{bibid}#C
\Citetitle{bibid}#C
\Citetitle*[prenote%text][postnote%text]{bibid}#C
\Citetitle*[postnote%text]{bibid}#C
\Citetitle*{bibid}#C

\citeyear[prenote%text][postnote%text]{bibid}#C
\citeyear[postnote%text]{bibid}#C
\citeyear{bibid}#C
\citeyear*[prenote%text][postnote%text]{bibid}#C
\citeyear*[postnote%text]{bibid}#C
\citeyear*{bibid}#C

\citedate[prenote%text][postnote%text]{bibid}#C
\citedate[postnote%text]{bibid}#C
\citedate{bibid}#C
\citedate*[prenote%text][postnote%text]{bibid}#C
\citedate*[postnote%text]{bibid}#C
\citedate*{bibid}#C

\citeurl[prenote%text][postnote%text]{bibid}#C
\citeurl[postnote%text]{bibid}#C
\citeurl{bibid}#C

\parentext{text}#*
\brackettext{text}#*

\nocite{bibid}#C

\fullcite[prenote%text][postnote%text]{bibid}#C
\fullcite[postnote%text]{bibid}#C
\fullcite{bibid}#C

\footfullcite[prenote%text][postnote%text]{bibid}#C
\footfullcite[postnote%text]{bibid}#C
\footfullcite{bibid}#C

\volcite{volume}{bibid}#C
\volcite[prenote%text]{volume}{bibid}#C
\volcite{volume}[pages]{bibid}#C
\volcite[prenote%text]{volume}[pages]{bibid}#C
\Volcite{volume}{bibid}#C
\Volcite[prenote%text]{volume}{bibid}#C
\Volcite{volume}[pages]{bibid}#C
\Volcite[prenote%text]{volume}[pages]{bibid}#C

\volcites{volume}{bibid}{volume}{bibid}#C
\volcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\volcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\volcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\volcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\volcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\volcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Volcites{volume}{bibid}{volume}{bibid}#C
\Volcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Volcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Volcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Volcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Volcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Volcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\pvolcite{volume}{bibid}#C
\pvolcite[prenote%text]{volume}{bibid}#C
\pvolcite{volume}[pages]{bibid}#C
\pvolcite[prenote%text]{volume}[pages]{bibid}#C
\Pvolcite{volume}{bibid}#C
\Pvolcite[prenote%text]{volume}{bibid}#C
\Pvolcite{volume}[pages]{bibid}#C
\Pvolcite[prenote%text]{volume}[pages]{bibid}#C

\pvolcites{volume}{bibid}{volume}{bibid}#C
\pvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\pvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\pvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\pvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\pvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\pvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Pvolcites{volume}{bibid}{volume}{bibid}#C
\Pvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Pvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Pvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Pvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Pvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Pvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\fvolcite{volume}{bibid}#C
\fvolcite[prenote%text]{volume}{bibid}#C
\fvolcite{volume}[pages]{bibid}#C
\fvolcite[prenote%text]{volume}[pages]{bibid}#C
\Fvolcite{volume}{bibid}#C
\Fvolcite[prenote%text]{volume}{bibid}#C
\Fvolcite{volume}[pages]{bibid}#C
\Fvolcite[prenote%text]{volume}[pages]{bibid}#C

\fvolcites{volume}{bibid}{volume}{bibid}#C
\fvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\fvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\fvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\fvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\fvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\fvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Fvolcites{volume}{bibid}{volume}{bibid}#C
\Fvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Fvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Fvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Fvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Fvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Fvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\ftvolcite{volume}{bibid}#C
\ftvolcite[prenote%text]{volume}{bibid}#C
\ftvolcite{volume}[pages]{bibid}#C
\ftvolcite[prenote%text]{volume}[pages]{bibid}#C
\Ftvolcite{volume}{bibid}#C
\Ftvolcite[prenote%text]{volume}{bibid}#C
\Ftvolcite{volume}[pages]{bibid}#C
\Ftvolcite[prenote%text]{volume}[pages]{bibid}#C

\ftvolcites{volume}{bibid}{volume}{bibid}#C
\ftvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\ftvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\ftvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\ftvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\ftvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\ftvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Ftvolcites{volume}{bibid}{volume}{bibid}#C
\Ftvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Ftvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Ftvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Ftvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Ftvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Ftvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\svolcite{volume}{bibid}#C
\svolcite[prenote%text]{volume}{bibid}#C
\svolcite{volume}[pages]{bibid}#C
\svolcite[prenote%text]{volume}[pages]{bibid}#C
\Svolcite{volume}{bibid}#C
\Svolcite[prenote%text]{volume}{bibid}#C
\Svolcite{volume}[pages]{bibid}#C
\Svolcite[prenote%text]{volume}[pages]{bibid}#C

\svolcites{volume}{bibid}{volume}{bibid}#C
\svolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\svolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\svolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\svolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\svolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\svolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Svolcites{volume}{bibid}{volume}{bibid}#C
\Svolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Svolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Svolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Svolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Svolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Svolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\tvolcite{volume}{bibid}#C
\tvolcite[prenote%text]{volume}{bibid}#C
\tvolcite{volume}[pages]{bibid}#C
\tvolcite[prenote%text]{volume}[pages]{bibid}#C
\Tvolcite{volume}{bibid}#C
\Tvolcite[prenote%text]{volume}{bibid}#C
\Tvolcite{volume}[pages]{bibid}#C
\Tvolcite[prenote%text]{volume}[pages]{bibid}#C

\tvolcites{volume}{bibid}{volume}{bibid}#C
\tvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\tvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\tvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\tvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\tvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\tvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Tvolcites{volume}{bibid}{volume}{bibid}#C
\Tvolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Tvolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Tvolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Tvolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Tvolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Tvolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\avolcite{volume}{bibid}#C
\avolcite[prenote%text]{volume}{bibid}#C
\avolcite{volume}[pages]{bibid}#C
\avolcite[prenote%text]{volume}[pages]{bibid}#C
\Avolcite{volume}{bibid}#C
\Avolcite[prenote%text]{volume}{bibid}#C
\Avolcite{volume}[pages]{bibid}#C
\Avolcite[prenote%text]{volume}[pages]{bibid}#C

\avolcites{volume}{bibid}{volume}{bibid}#C
\avolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\avolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\avolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\avolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\avolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\avolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\Avolcites{volume}{bibid}{volume}{bibid}#C
\Avolcites(pre%text){volume}{bibid}{volume}{bibid}#*C
\Avolcites(pre%text)(post%text){volume}{bibid}{volume}{bibid}#C
\Avolcites(pre%text)(post%text)[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Avolcites[pre%text]{volume}{bibid}[pre%text]{volume}{bibid}#*C
\Avolcites[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#*C
\Avolcites(pre%text)(post%text)[pre%text][post%text]{volume}{bibid}[pre%text][post%text]{volume}{bibid}#C

\notecite[prenote%text][postnote%text]{bibid}#C
\notecite[postnote%text]{bibid}#C
\notecite{bibid}#C
\Notecite[prenote%text][postnote%text]{bibid}#C
\Notecite[postnote%text]{bibid}#C
\Notecite{bibid}#C

\pnotecite[prenote%text][postnote%text]{bibid}#C
\pnotecite[postnote%text]{bibid}#C
\pnotecite{bibid}#C
\Pnotecite[prenote%text][postnote%text]{bibid}#C
\Pnotecite[postnote%text]{bibid}#C
\Pnotecite{bibid}#C

\fnotecite[prenote%text][postnote%text]{bibid}#C
\fnotecite[postnote%text]{bibid}#C
\fnotecite{bibid}#C

\citename[prenote%text][postnote%text]{bibid}[format]{name list}#C
\citename[postnote%text]{bibid}[format]{name list}#C
\citename[postnote%text]{bibid}{name list}#C
\citename{bibid}[format]{name list}#C
\citename{bibid}{name list}#C

\citelist[prenote%text][postnote%text]{bibid}[format]{literal list}#C
\citelist[postnote%text]{bibid}[format]{literal list}#C
\citelist[postnote%text]{bibid}{literal list}#C
\citelist{bibid}[format]{literal list}#C
\citelist{bibid}{literal list}#C

\citefield[prenote%text][postnote%text]{bibid}[format]{field}#C
\citefield[postnote%text]{bibid}[format]{field}#C
\citefield[postnote%text]{bibid}{field}#C
\citefield{bibid}[format]{field}#C
\citefield{bibid}{field}#C

\citereset
\citereset*
\mancite

\pno
\ppno
\nopp
\psq
\psqq
\sqspace#*
\ppspace#*
\pnfmt{text}#*
\RN{integer}
\RNfont#*
\Rn{integer}
\Rnfont#*

#ifOption:natbib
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
#ifOption:natbib=true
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

#ifOption:mcite
\mcite[prenote%text][postnote%text]{bibid}#C
\mcite[postnote%text]{bibid}#C
\mcite{bibid}#C
\Mcite[prenote%text][postnote%text]{bibid}#C
\Mcite[postnote%text]{bibid}#C
\Mcite{bibid}#C

\mparencite[prenote%text][postnote%text]{bibid}#C
\mparencite[postnote%text]{bibid}#C
\mparencite{bibid}#C
\Mparencite[prenote%text][postnote%text]{bibid}#C
\Mparencite[postnote%text]{bibid}#C
\Mparencite{bibid}#C

\mfootcite[prenote%text][postnote%text]{bibid}#C
\mfootcite[postnote%text]{bibid}#C
\mfootcite{bibid}#C
\mfootcitetext[prenote%text][postnote%text]{bibid}#C
\mfootcitetext[postnote%text]{bibid}#C
\mfootcitetext{bibid}#C

\mtextcite[prenote%text][postnote%text]{bibid}#C
\mtextcite[postnote%text]{bibid}#C
\mtextcite{bibid}#C
\Mtextcite[prenote%text][postnote%text]{bibid}#C
\Mtextcite[postnote%text]{bibid}#C
\Mtextcite{bibid}#C

\msupercite{bibid}#C

\mcite*[prenote%text][postnote%text]{bibid}#C
\mcite*[postnote%text]{bibid}#C
\mcite*{bibid}#C

\mparencite*[prenote%text][postnote%text]{bibid}#C
\mparencite*[postnote%text]{bibid}#C
\mparencite*{bibid}#C

\mautocite[prenote%text][postnote%text]{bibid}#C
\mautocite[postnote%text]{bibid}#C
\mautocite{bibid}#C
\Mautocite[prenote%text][postnote%text]{bibid}#C
\Mautocite[postnote%text]{bibid}#C
\Mautocite{bibid}#C
\mautocite*[prenote%text][postnote%text]{bibid}#C
\mautocite*[postnote%text]{bibid}#C
\mautocite*{bibid}#C
\Mautocite*[prenote%text][postnote%text]{bibid}#C
\Mautocite*[postnote%text]{bibid}#C
\Mautocite*{bibid}#C
#endif
#ifOption:mcite=true
\mcite[prenote%text][postnote%text]{bibid}#C
\mcite[postnote%text]{bibid}#C
\mcite{bibid}#C
\Mcite[prenote%text][postnote%text]{bibid}#C
\Mcite[postnote%text]{bibid}#C
\Mcite{bibid}#C

\mparencite[prenote%text][postnote%text]{bibid}#C
\mparencite[postnote%text]{bibid}#C
\mparencite{bibid}#C
\Mparencite[prenote%text][postnote%text]{bibid}#C
\Mparencite[postnote%text]{bibid}#C
\Mparencite{bibid}#C

\mfootcite[prenote%text][postnote%text]{bibid}#C
\mfootcite[postnote%text]{bibid}#C
\mfootcite{bibid}#C
\mfootcitetext[prenote%text][postnote%text]{bibid}#C
\mfootcitetext[postnote%text]{bibid}#C
\mfootcitetext{bibid}#C

\mtextcite[prenote%text][postnote%text]{bibid}#C
\mtextcite[postnote%text]{bibid}#C
\mtextcite{bibid}#C
\Mtextcite[prenote%text][postnote%text]{bibid}#C
\Mtextcite[postnote%text]{bibid}#C
\Mtextcite{bibid}#C

\msupercite{bibid}#C

\mcite*[prenote%text][postnote%text]{bibid}#C
\mcite*[postnote%text]{bibid}#C
\mcite*{bibid}#C

\mparencite*[prenote%text][postnote%text]{bibid}#C
\mparencite*[postnote%text]{bibid}#C
\mparencite*{bibid}#C

\mautocite[prenote%text][postnote%text]{bibid}#C
\mautocite[postnote%text]{bibid}#C
\mautocite{bibid}#C
\Mautocite[prenote%text][postnote%text]{bibid}#C
\Mautocite[postnote%text]{bibid}#C
\Mautocite{bibid}#C
\mautocite*[prenote%text][postnote%text]{bibid}#C
\mautocite*[postnote%text]{bibid}#C
\mautocite*{bibid}#C
\Mautocite*[prenote%text][postnote%text]{bibid}#C
\Mautocite*[postnote%text]{bibid}#C
\Mautocite*{bibid}#C
#endif

## 3.10 Localization Commands ##
\DefineBibliographyStrings{language}{definitions}
\DefineBibliographyExtras{language}{code}
\UndefineBibliographyExtras{language}{code}
\DefineHyphenationExceptions{language}{text}
\NewBibliographyString{bibid}#C

## 3.11 Entry Querying Commands ##
\ifentryseen{entrykey}{true}{false}#*
\ifentryinbib{entrykey}{true}{false}#*
\ifentrycategory{entrykey}{category}{true}{false}#*
\ifentrykeyword{entrykey}{keyword}{true}{false}#*

## 3.12 Formatting Commands ##
\bibsetup#*
\bibfont#*
\citesetup#*
\newblockpunct#*
\newunitpunct#*
\finentrypunct#*
\entrysetpunct#*
\bibnamedelima#*
\bibnamedelimb#*
\bibnamedelimc#*
\bibnamedelimd#*
\bibnamedelimi#*
\bibinitperiod#*
\bibinitdelim#*
\bibinithyphendelim#*
\bibindexnamedelima#*
\bibindexnamedelimb#*
\bibindexnamedelimc#*
\bibindexnamedelimd#*
\bibindexnamedelimi#*
\bibindexinitperiod#*
\bibindexinitdelim#*
\bibindexinithyphendelim#*
\revsdnamepunct#*
\bibnamedash#*
\labelnamepunct#*
\subtitlepunct#*
\intitlepunct#*
\bibpagespunct#*
\bibpagerefpunct#*
\bibeidpunct#*
\multinamedelim#*
\finalnamedelim#*
\revsdnamedelim#*
\andothersdelim#*
\multilistdelim#*
\finallistdelim#*
\andmoredelim#*
\multicitedelim#*
\multiciterangedelim#*
\multicitesubentrydelim#*
\multicitesubentryrangedelim#*
\supercitedelim#*
\superciterangedelim#*
\supercitesubentrydelim#*
\supercitesubentryrangedelim#*
\compcitedelim#*
\textcitedelim#*
\nametitledelim#*
\nameyeardelim#*
\namelabeldelim#*
\nonameyeardelim#*
\authortypedelim#*
\editortypedelim#*
\translatortypedelim#*
\labelalphaothers#*
\sortalphaothers#*
\volcitedelim#*
\mkvolcitenote{volume}{pages}#*
\prenotedelim#*
\postnotedelim#*
\extpostnotedelim#*
\multiprenotedelim#*
\multipostnotedelim#*
\mkbibnamefamily{text}#*
\mkbibnamegiven{text}#*
\mkbibnameprefix{text}#*
\mkbibnamesuffix{text}#*
\mkbibcompletenamefamily#*
\mkbibcompletenamefamilygiven#*
\mkbibcompletenamegivenfamily#*
\mkbibcompletename#*
\datecircadelim#*
\dateeradelim#*
\dateuncertainprint#*
\enddateuncertainprint#*
\datecircaprint#*
\enddatecircaprint#*
\datecircaprintiso#*
\enddatecircaprintiso#*
\dateeraprint{yearfield}#*
\dateeraprintpre#*
\relatedpunct#*
\relateddelim#*
\begrelateddelim#*
\bibleftparen#*
\bibrightparen#*
\bibleftbracket#*
\bibrightbracket#*

\DeclareDelimFormat{name}{code}#*
\DeclareDelimFormat[context]{name}{code}#*
\DeclareDelimFormat*{name}{code}#*
\DeclareDelimFormat*[context]{name}{code}#*
\DeclareDelimAlias{alias}{delim}#*
\DeclareDelimAlias[alias context]{alias}[delim context]{delim}#*
\DeclareDelimAlias*[alias context]{alias}[delim context]{delim}#*
\printdelim{name}#*
\printdelim[context]{name}#*
\delimcontext{context}#*
\DeclareDelimcontextAlias{alias}{name}#*
\UndeclareDelimcontextAlias{alias}#*

\bibrangedash#*
\bibrangessep#*
\bibdatesep#*
\bibdatendsep#*
\bibdaterangesep#*
\mkbibdatelong{year}{month}{day}#*
\mkbibdateshort{year}{month}{day}#*
\mkbibtimezone{timezone}#*
\bibdateuncertain#*
\bibdateeraprefix#*
\bibdateeraendprefix#*
\bibtimesep#*
\bibutctimezone#*
\bibtimezonesep#*
\bibtzminsep#*
\bibdatetimesep #*
\finalandcomma#*
\finalandsemicolon#*
\mkbibordinal{integer}#*
\mkbibmascord{integer}#*
\mkbibfemord{integer}#*
\mkbibneutord{integer}#*
\mkbibordedition{integer}#*
\mkbibordseries{integer}#*

\bibhang#*
\biblabelsep#*
\bibitemsep#*
\bibnamesep#*
\bibinitsep#*
\bibparsep#*
\theabbrvpenalty#*
\thehighnamepenalty#*
\thelownamepenalty#*
\thebiburlbigbreakpenalty#*
\thebiburlbreakpenalty#*
\thebiburlnumpenalty#*
\thebiburlucpenalty#*
\thebiburllcpenalty#*
\biburlbigskip#*
\biburlnumskip#*
\biburlucskip#*
\biburllcskip#*

\bibellipsis#*
\noligature#*
\hyphenate#*
\hyphen#*
\nbhyphen#*
\nohyphenation#*
\textnohyphenation{text}#*
\mknumalph{integer}#*
\mkbibacro{text}#*
\autocap{character}#*

## 3.13 Language-specific Notes ##
# Spanish
\thesmartand#*
\forceE{text}#*
\forceY{text}#*
# catalan and french
\smartof#*
\forceD{text}#*
\forceDE{text}#*

## 3.14 Usage Notes ##
\bibabstractprefix#*
\bibannotationprefix#*

## 3.15 Hints and Caveats ##
# koma-script classes
\ifkomabibtotoc{true}{false}#*
\ifkomabibtotocnumbered{true}{false}#*
# memoir class
\ifmemoirbibintoc{true}{false}#*

## 4.2 Bibliography Styles ##
\RequireBibliographyStyle{style}#*
\InitializeBibliographyStyle{code}#*
\DeclareBibliographyDriver{entrytype}{code}#*
\DeclareBibliographyAlias{alias}{entrytype}#*
\DeclareBibliographyOption{key%plain}{code}#*
\DeclareBibliographyOption[datatype]{key%plain}{code}#*
\DeclareBibliographyOption{key%plain}[value]{code}#*
\DeclareBibliographyOption[datatype]{key%plain}[value]{code}#*
\DeclareTypeOption{key%plain}{code}#*
\DeclareTypeOption[datatype]{key%plain}{code}#*
\DeclareTypeOption{key%plain}[value]{code}#*
\DeclareTypeOption[datatype]{key%plain}[value]{code}#*
\DeclareEntryOption{key%plain}{code}#*
\DeclareEntryOption[datatype]{key%plain}{code}#*
\DeclareEntryOption{key%plain}[value]{code}#*
\DeclareEntryOption[datatype]{key%plain}[value]{code}#*
\DeclareBiblatexOption{scope}{key%plain}{code}#*
\DeclareBiblatexOption{scope}[datatype]{key%plain}{code}#*
\DeclareBiblatexOption{scope}{key%plain}[value]{code}#*
\DeclareBiblatexOption{scope}[datatype]{key%plain}[value]{code}#*

## 4.3 Citation Styles ##
\RequireCitationStyle{style}#*
\InitializeCitationStyle{code}#*
\OnManualCitation{code}#*
\DeclareCiteCommand{cmd}{precode}{loopcode}{sepcode}{postcode}#*d
\DeclareCiteCommand{cmd}[wrapper]{precode}{loopcode}{sepcode}{postcode}#*d
\DeclareCiteCommand*{cmd}{precode}{loopcode}{sepcode}{postcode}#*d
\DeclareCiteCommand*{cmd}[wrapper]{precode}{loopcode}{sepcode}{postcode}#*d
\DeclareMultiCiteCommand{cmd}{cite}{delimiter}#*d
\DeclareMultiCiteCommand{cmd}[wrapper]{cite}{delimiter}#*d
\DeclareAutoCiteCommand{name}{cite}{multicite}#*
\DeclareAutoCiteCommand{name}[position%keyvals]{cite}{multicite}#*
#keyvals:\DeclareAutoCiteCommand
r
l
f
#endkeyvals
\DeclareCitePunctuationPosition{cmd}{position%keyvals}#*d
#keyvals:\DeclareCitePunctuationPosition
r
l
f
c
o
d
#endkeyvals

## 4.4 Data Interface ##
\DeprecateField{field}{message}#*
\DeprecateList{list}{message}#*
\DeprecateName{name}{message}#*
\DeprecateFieldWithReplacement{field}{replacement}#*
\DeprecateListWithReplacement{list}{replacement}#*
\DeprecateNameWithReplacement{name}{replacement}#*
\printfield{field}#*
\printfield[format]{field}#*
\printlist{literal list}#*
\printlist[format]{literal list}#*
\printlist[format][start-stop]{literal list}#*
\printnames{name list}#*
\printnames[format]{name list}#*
\printnames[format][start-stop]{name list}#*
\printtext{text}#*
\printtext[format]{text}#*
\printfile{file}#*
\printfile[format]{file}#*
\printdate#*
\printdateextra#*
\printlabeldate#*
\printlabeldateextra#*
\printlabeltime#*
\printorigdate#*
\printeventdate#*
\printurldate#*
\printtime#*
\printorigtime#*
\printeventtime#*
\printurltime#*
\indexfield{field}#*
\indexfield[format]{field}#*
\indexlist{literal list}#*
\indexlist[format]{literal list}#*
\indexlist[format][start-stop]{literal list}#*
\indexnames{name list}#*
\indexnames[format]{name list}#*
\indexnames[format][start-stop]{name list}#*
\entrydata{key%plain}{code}#*
\entrydata*{key%plain}{code}#*
\entryset{precode}{postcode}#*
\DeclareFieldInputHandler{field}{code}#*
\DeclareListInputHandler{list}{code}#*
\DeclareNameInputHandler{name}{code}#*
\NewCount#S
\NewOption#S
\NewValue#S

# Formatting Directives
\DeclareFieldFormat[entrytype, ...]{format}{code}#*
\DeclareFieldFormat*{format}{code}#*
\DeclareListFormat[entrytype, ...]{format}{code}#*
\DeclareListFormat*{format}{code}#*
\DeclareNameFormat[entrytype, ...]{format}{code}#*
\DeclareNameFormat*{format}{code}#*
\namepartprefix#*
\namepartprefixi#*
\namepartfamily#*
\namepartfamilyi#*
\namepartsuffix#*
\namepartsuffixi#*
\namepartgiven#*
\namepartgiveni#*
\DeclareListWrapperFormat[entrytype, ...]{format}{code}#*
\DeclareListWrapperFormat*{format}{code}#*
\DeclareNameWrapperFormat[entrytype, ...]{format}{code}#*
\DeclareNameWrapperFormat*{format}{code}#*
\DeclareIndexFieldFormat[entrytype, ...]{format}{code}#*
\DeclareIndexFieldFormat*{format}{code}#*
\DeclareIndexListFormat[entrytype, ...]{format}{code}#*
\DeclareIndexListFormat*{format}{code}#*
\DeclareIndexNameFormat[entrytype, ...]{format}{code}#*
\DeclareIndexNameFormat*{format}{code}#*
\DeclareFieldAlias[entry type]{alias}[format entry type]{format}#*
\DeclareFieldAlias{alias}{format}#*
\DeclareListAlias[entry type]{alias}[format entry type]{format}#*
\DeclareListAlias{alias}{format}#*
\DeclareNameAlias[entry type]{alias}[format entry type]{format}#*
\DeclareNameAlias{alias}{format}#*
\DeclareListWrapperAlias[entry type]{alias}[format entry type]{format}#*
\DeclareListWrapperAlias{alias}{format}#*
\DeclareNameWrapperAlias[entry type]{alias}[format entry type]{format}#*
\DeclareNameWrapperAlias{alias}{format}#*
\DeclareIndexFieldAlias[entry type]{alias}[format entry type]{format}#*
\DeclareIndexFieldAlias{alias}{format}#*
\DeclareIndexListAlias[entry type]{alias}[format entry type]{format}#*
\DeclareIndexListAlias{alias}{format}#*
\DeclareIndexNameAlias[entry type]{alias}[format entry type]{format}#*
\DeclareIndexNameAlias{alias}{format}#*
\DeprecateFieldFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateFieldFormatWithReplacement{alias}{format}#*
\DeprecateListFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateListFormatWithReplacement{alias}{format}#*
\DeprecateNameFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateNameFormatWithReplacement{alias}{format}#*
\DeprecateListWrapperFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateListWrapperFormatWithReplacement{alias}{format}#*
\DeprecateNameWrapperFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateNameWrapperFormatWithReplacement{alias}{format}#*
\DeprecateIndexFieldFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateIndexFieldFormatWithReplacement{alias}{format}#*
\DeprecateIndexListFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateIndexListFormatWithReplacement{alias}{format}#*
\DeprecateIndexNameFormatWithReplacement[entry type]{alias}[format entry type]{format}#*
\DeprecateIndexNameFormatWithReplacement{alias}{format}#*

## 4.5 Customization ##
\DeclareDatafieldSet{name}{specification}#*
\member#*
\member[options%keyvals]#*
#keyvals:\member
fieldtype=
datatype=
field=
#endkeyvals
\DeclareSourcemap{specification}#*
\maps{elements}#*
\maps[options%keyvals]{elements}#*
#keyvals:\maps
datatype=#bibtex,biblatexml
overwrite#true,false
#endkeyvals
\map{restrictions,steps}#*
\map[options%keyvals]{restrictions,steps}#*
#keyvals:\map
overwrite#true,false
foreach=%<loopval%>
refsection=%<integer%>
#endkeyvals
\regexp{regexp}#*
\perdatasource{datasource}#*
\pertype{entrytype}#*
\pernottype{entrytype}#*
\step#*
\step[options%keyvals]#*
#keyvals:\step
typesource=%<entrytype%>
typetarget=%<entrytype%>
fieldsource=%<entryfield%>
notfield=%<entryfield%>
fieldtarget=%<entryfield%>
match=%<regexp%>
matchi=%<regexp%>
notmatch=%<regexp%>
notmatchi=%<regexp%>
replace=%<regexp%>
fieldset=%<entryfield%>
fieldvalue=%<string%>
entryclone=%<clonekey%>
entrynew=%<entrynewkey%>
entrynewtype=%<string%>
entrytarget=%<string%>
cited#true,false
nocited#true,false
citedornocited#true,false
allnocited#true,false
starnocited#true,false
entrynocite#true,false
entrynull#true,false
append#true,false
appendstrict#true,false
final#true,false
null#true,false
origfield#true,false
origfieldval#true,false
origentrytype#true,false
#endkeyvals
\DeclareStyleSourcemap{specification}#*
\DeclareDriverSourcemap{specification}#*
\DeclareDriverSourcemap[datatype=driver]{specification}#*
\DeclareDatamodelConstant{name}{constantdef}#*
\DeclareDatamodelConstant[options%keyvals]{name}{constantdef}#*
#keyvals:\DeclareDatamodelConstant
type=#string,list
#endkeyvals
\DeclareDatamodelEntrytypes{entrytypes}#*
\DeclareDatamodelEntrytypes[options%keyvals]{entrytypes}#*
#keyvals:\DeclareDatamodelEntrytypes
skipout#true,false
#endkeyvals
\DeclareDatamodelFields{fields}#*
\DeclareDatamodelFields[options%keyvals]{fields}#*
#keyvals:\DeclareDatamodelFields
type=%<field type%>
format=%<field format%>
datatype=%<field datatype%>
nullok#true,false
skipout#true,false
label#true,false
#endkeyvals
\DeclareDatamodelEntryfields{fields}#*
\DeclareDatamodelEntryfields[entrytypes]{fields}#*
\DeclareDatamodelConstraints{specification}#*
\DeclareDatamodelEntryfields[entrytypes]{specification}#*
\constraint{elements}#*
\constraint[options%keyvals]{elements}#*
#keyvals:\constraint
type=#data,mandatory,conditional
datatype=#integer,isbn,issn,ismn,datepart,pattern
rangemin=%<number%>
rangemax=%<number%>
pattern=
#endkeyvals
\constraintfieldsor{fields}#*
\constraintfieldsxor{fields}#*
\antecedent{fields}#*
\antecedent[options%keyvals]{fields}#*
\consequent{fields}#*
\consequent[options%keyvals]{fields}#*
#keyvals:\antecedent,\consequent
quantifier=#all,one,none
#endkeyvals
\constraintfield{field}#*
\ResetDatamodelEntrytypes#*
\ResetDatamodelFields#*
\ResetDatamodelEntryfields#*
\ResetDatamodelConstraints#*

\DeclareLabelalphaTemplate{specification}#*
\DeclareLabelalphaTemplate[entrytypes]{specification}#*
\labelelement{elements}#*
\field{field}#*
\field[options%keyvals]{field}#*
#keyvals:\field
final#true,false
lowercase#true,false
strwidth=%<integer%>
strside=#left,right
padside=#left,right
padwidth=%<integer%>
padchar=%<character%>
uppercase#true,false
varwidth#true,false
varwidthnorm#true,false
varwidthlist#true,false
strwidthmax=%<integer%>
strfixedcount=%<integer%>
ifnames=%<range%>
names=%<range%>
namessep=%<string%>
noalphaothers#true,false
#endkeyvals
\literal{characters}#*
\DeclareLabelalphaNameTemplate{specification}#*
\DeclareLabelalphaNameTemplate[name]{specification}#*
\namepart{namepart}#*
\namepart[options%keyvals]{namepart}#*
#keyvals:\namepart
use#true,false
pre#true,false
compound#true,false
strwidth=%<integer%>
strside=#left,right
inits#true,false
base#true,false
disambiguation=#none,init,initorfull,full
hashscope=#init,full
#endkeyvals
\DeclareNolabel{specification}#*
\nolabel{regexp}#*
\DeclareNolabelwidthcount{specification}#*
\nolabelwidthcount{regexp}#*

\DeclareSortingTemplate{name}{specification}#*
\DeclareSortingTemplate[options%keyvals]{name}{specification}#*
#keyvals:\DeclareSortingTemplate
locale=
#endkeyvals
\sort{elements}#*
\sort[options%keyvals]{elements}#*
#keyvals:\sort
locale=
direction=#ascending,descending
final#true,false
sortcase#true,false
sortupper#true,false
#endkeyvals
\citecount#*
\citeorder#*
\intciteorder#*
\DeclareSortingNamekeyTemplate{specification}#*
\DeclareSortingNamekeyTemplate[name]{specification}#*
\visibility{visibility scope}#*
\keypart{part}#*
\DeclareSortExclusion{entrytype list}{field list}#*
\DeclareSortInclusion{entrytype list}{field list}#*
\DeclarePresort{string}#*
\DeclarePresort[entrytype list]{string}#*
\DeclareSortTranslit{specification}#*
\DeclareSortTranslit[entrytype]{specification}#*
\translit{field}{from}{to}#*
\translit[lang ids]{field}{from}{to}#*

\DeclareBiblistFilter{name}{specification}#*
\filter{filter}#*
\filter[filterspec%keyvals]{filter}#*
#keyvals:\filter
type=
nottype=
subtype=
notsubtype=
keyword=
notkeyword=
field=
notfield=
filter=
#endkeyvals
\filteror{type}{filters}#*

\DeclareNoinit{specification}#*
\noinit{regexp}#*

\DeclareNosort{specification}#*
\nosort{field}{regexp}#*

\DeclareNonamestring{specification}#*
\nonamestring{field}{regexp}#*

\DeclareLabelname{specification}#*
\DeclareLabelname[entrytype list]{specification}#*
\DeclareLabeldate{specification}#*
\DeclareLabeldate[entrytype list]{specification}#*
\DeclareExtradate{specification}#*
\scope{code}#*
\DeclareExtradateContext{specification}#*
\DeclareExtradateContext[entrytype list]{specification}#*
\DeclareLabeltitle{specification}#*
\DeclareLabeltitle[entrytype list]{specification}#*

\DefaultInheritance{options%keyvals}#*
\DefaultInheritance[exceptions]{options%keyvals}#*
\except{source}{target}{options%keyvals}#*
#keyvals:\DefaultInheritance,\except
all#true,false
override#true,false
ignore=%<csv list of uniqueness options%>
#endkeyvals
\DeclareDataInheritance{source}{target}{rules}#*
\DeclareDataInheritance[options%keyvals]{source}{target}{rules}#*
#keyvals:\DeclareDataInheritance
ignore=%<csv list of uniqueness options%>
#endkeyvals
\inherit{source}{target}#*
\inherit[options%keyvals]{source}{target}#*
#keyvals:\inherit
override#true,false
#endkeyvals
\noinherit{source}#*
\ResetDataInheritance#*

## 4.6 Auxiliary Commands ##
\thefield{field}#*
\strfield{field}#*
\csfield{field}#*
\usefield{command}{field}#*
\thelist{literal list}#*
\strlist{literal list}#*
\thefirstlistitem{literal list}#*
\strfirstlistitem{literal list}#*
\usefirstlistitem{cmd}{literal list}#*
\thename{name list}#*
\strname{name list}#*
\savefield{field}{cmd}#*d
\savefield*{field}{cmd}#*d
\savelist{literal list}{cmd}#*d
\savelist*{literal list}{cmd}#*d
\savename{name list}{cmd}#*d
\savename*{name list}{cmd}#*d
\savefieldcs{field}{csname}#*
\savefieldcs*{field}{csname}#*
\savelistcs{literal list}{csname}#*
\savelistcs*{literal list}{csname}#*
\savenamecs{name list}{csname}#*
\savenamecs*{name list}{csname}#*
\restorefield{field}{cmd}#*
\restorelist{literal list}{cmd}#*
\restorename{name list}{cmd}#*
\clearfield{field}#*
\clearlist{literal list}#*
\clearname{name list}#*

\ifdatejulian{true}{false}#*
\ifenddatejulian{true}{false}#*
\ifdateera{era}{true}{false}#*
\ifenddateera{era}{true}{false}#*
\ifdatecirca{true}{false}#*
\ifenddatecirca{true}{false}#*
\ifdateuncertain{true}{false}#*
\ifenddateuncertain{true}{false}#*
\ifdateunknown{true}{false}#*
\ifenddateunknown{true}{false}#*
\iflabeldateisdate{true}{false}#*
\ifdatehasyearonlyprecision{datetype}{true}{false}#*
\ifdatehastime{datetype}{true}{false}#*
\ifdateshavedifferentprecision{datetype1}{datetype2}{true}{false}#*
\ifdateyearsequal{datetype1}{datetype2}{true}{false}#*
\ifdatesequal{datetype1}{datetype2}{true}{false}#*
\ifdaterangesequal{datetype1}{datetype2}{true}{false}#*
\ifcaselang{true}{false}#*
\ifcaselang[language]{true}{false}#*
\ifsortingnamekeytemplatename{string}{true}{false}#*
\ifuniquenametemplatename{string}{true}{false}#*
\iflabelalphanametemplatename{string}{true}{false}#*
\ifnamehashtemplatename{string}{true}{false}#*
\iffieldundef{field}{true}{false}#*
\iflistundef{literal list}{true}{false}#*
\ifnameundef{name list}{true}{false}#*
\iffieldsequal{field1}{field2}{true}{false}#*
\iflistsequal{literal list1}{literal list2}{true}{false}#*
\ifnamesequal{name list1}{name list2}{true}{false}#*
\iffieldequals{field}{cmd}{true}{false}#*
\iflistequals{literal list}{cmd}{true}{false}#*
\ifnameequals{name list}{cmd}{true}{false}#*
\iffieldequalcs{field}{csname}{true}{false}#*
\iflistequalcs{literal list}{csname}{true}{false}#*
\ifnameequalcs{name list}{csname}{true}{false}#*
\iffieldequalstr{field}{string}{true}{false}#*
\iffieldxref{field}{true}{false}#*
\iflistxref{literal list}{true}{false}#*
\ifnamexref{name list}{true}{false}#*
\ifcurrentfield{field}{true}{false}#*
\ifcurrentlist{literal list}{true}{false}#*
\ifcurrentname{name list}{true}{false}#*
\ifuseprefix{true}{false}#*
\ifuseauthor{true}{false}#*
\ifuseeditor{true}{false}#*
\ifusetranslator{true}{false}#*
\ifcrossrefsource{true}{false}#*
\ifxrefsource{true}{false}#*
\ifsingletitle{true}{false}#*
\ifnocite{true}{false}#*
\ifuniquetitle{true}{false}#*
\ifuniquebaretitle{true}{false}#*
\ifuniquework{true}{false}#*
\ifuniqueprimaryauthor{true}{false}#*
\ifandothers{list}{true}{false}#*
\ifmorenames{true}{false}#*
\ifmoreitems{true}{false}#*
\ifterseinits{true}{false}#*
\ifentrytype{type}{true}{false}#*
\ifkeyword{keyword}{true}{false}#*
\ifentrykeyword{entrykey}{keyword}{true}{false}#*
\ifcategory{category}{true}{false}#*
\ifentrycategory{entrykey}{category}{true}{false}#*
\ifciteseen{true}{false}#*
\ifentryseen{entrykey}{true}{false}#*
\ifentryinbib{entrykey}{true}{false}#*
\iffirstcitekey{true}{false}#*
\iflastcitekey{true}{false}#*
\ifciteibid{true}{false}#*
\ifciteidem{true}{false}#*
\ifopcit{true}{false}#*
\ifloccit{true}{false}#*
\iffirstonpage{true}{false}#*
\ifsamepage{instance1}{instance2}{true}{false}#*
\ifinteger{string}{true}{false}#*
\hascomputableequivalent{string}{true}{false}#*
\ifiscomputable{string}{true}{false}#*
\getcomputableequivalent{string}{macro%cmd}#*d
\ifnumeral{string}{true}{false}#*
\ifnumerals{string}{true}{false}#*
\ifpages{string}{true}{false}#*
\iffieldint{field}{true}{false}#*
\fieldhascomputableequivalent{field}{true}{false}#*
\iffieldiscomputable{field}{true}{false}#*
\iffieldnum{field}{true}{false}#*
\iffieldnums{field}{true}{false}#*
\iffieldpages{field}{true}{false}#*
\ifbibstring{string}{true}{false}#*
\ifbibxstring{string}{true}{false}#*
\iffieldbibstring{field}{true}{false}#*
\iffieldplusstringbibstring{field}{string}{true}{false}#*
\ifdriver{entrytype}{true}{false}#*
\ifcapital{true}{false}#*
\ifcitation{true}{false}#*
\ifvolcite{true}{false}#*
\ifbibliography{true}{false}#*
\ifnatbibmode{true}{false}#*
\ifciteindex{true}{false}#*
\ifbibindex{true}{false}#*
\iffootnote{true}{false}#*
\thecitecounter#*
\themaxcitecounter#*
\thesavedcitecounter#*
\theuniquename#*
\theuniquelist#*
\theparenlevel#*
\themaxparens#*

\ifboolexpr{expression}{true}{false}#*
\ifthenelse{tests}{true}{false}#*

\newbibmacro{name}{definition}#*
\newbibmacro{name}[args]{definition}#*
\newbibmacro{name}[args][default]{definition}#*
\newbibmacro*{name}{definition}#*
\newbibmacro*{name}[args]{definition}#*
\newbibmacro*{name}[args][default]{definition}#*
\renewbibmacro{name}{definition}#*
\renewbibmacro{name}[args]{definition}#*
\renewbibmacro{name}[args][default]{definition}#*
\renewbibmacro*{name}{definition}#*
\renewbibmacro*{name}[args]{definition}#*
\renewbibmacro*{name}[args][default]{definition}#*
\providebibmacro{name}{definition}#*
\providebibmacro{name}[args]{definition}#*
\providebibmacro{name}[args][default]{definition}#*
\providebibmacro*{name}{definition}#*
\providebibmacro*{name}[args]{definition}#*
\providebibmacro*{name}[args][default]{definition}#*
\letbibmacro{alias}{name}#*
\letbibmacro*{alias}{name}#*
\usebibmacro{name}#*
\usebibmacro*{name}#*
\savecommand{cmd}#*
\restorecommand{cmd}#*
\savebibmacro{name}#*
\restorebibmacro{name}#*
\savefieldformat{format}#*
\savefieldformat[entrytype]{format}#*
\restorefieldformat{format}#*
\restorefieldformat[entrytype]{format}#*
\savelistformat{format}#*
\savelistformat[entrytype]{format}#*
\restorelistformat{format}#*
\restorelistformat[entrytype]{format}#*
\savenameformat{format}#*
\savenameformat[entrytype]{format}#*
\restorenameformat{format}#*
\restorenameformat[entrytype]{format}#*
\savelistwrapperformat{format}#*
\savelistwrapperformat[entrytype]{format}#*
\restorelistwrapperformat{format}#*
\restorelistwrapperformat[entrytype]{format}#*
\savenamewrapperformat{format}#*
\savenamewrapperformat[entrytype]{format}#*
\restorenamewrapperformat{format}#*
\restorenamewrapperformat[entrytype]{format}#*
\ifbibmacroundef{name}{true}{false}#*
\iffieldformatundef{name}{true}{false}#*
\iffieldformatundef[entrytype]{name}{true}{false}#*
\iflistformatundef{name}{true}{false}#*
\iflistformatundef[entrytype]{name}{true}{false}#*
\ifnameformatundef{name}{true}{false}#*
\ifnameformatundef[entrytype]{name}{true}{false}#*
\iflistwrapperformatundef{name}{true}{false}#*
\iflistwrapperformatundef[entrytype]{name}{true}{false}#*
\ifnamewrapperformatundef{name}{true}{false}#*
\ifnamewrapperformatundef[entrytype]{name}{true}{false}#*
\usedriver{code}{entrytype}#*
\bibhypertarget{name}{text}#*
\bibhyperlink{name}{text}#*
\bibhyperref{text}#*
\bibhyperref[entrykey]{text}#*
\ifhyperref{true}{false}#*
\docsvfield{field}#*
\forcsvfield{handler}{field}#*
\MakeCapital{text}#*
\MakeSentenceCase{text}#*
\MakeSentenceCase*{text}#*
\mkpageprefix{text}#*
\mkpageprefix[pagination]{text}#*
\mkpageprefix[pagination][postpro]{text}#*
\mkpagetotal{text}#*
\mkpagetotal[pagination]{text}#*
\mkpagetotal[pagination][postpro]{text}#*
\themincomprange#*
\themaxcomprange#*
\themincompwidth#*
\mkcomprange{text}#*
\mkcomprange[postpro]{text}#*
\mkcomprange[postpro][itempostpro]{text}#*
\mkcomprange*{text}#*
\mkcomprange*[postpro]{text}#*
\mkcomprange*[postpro][itempostpro]{text}#*
\mknormrange{text}#*
\mknormrange[postpro]{text}#*
\mknormrange[postpro][itempostpro]{text}#*
\mknormrange*{text}#*
\mknormrange*[postpro]{text}#*
\mknormrange*[postpro][itempostpro]{text}#*
\mkseqrange{text}#*
\mkseqrange[postpro]{text}#*
\mkseqrange[postpro][itempostpro]{text}#*
\mkseqrange*{text}#*
\mkseqrange*[postpro]{text}#*
\mkseqrange*[postpro][itempostpro]{text}#*
\mkautorange{text}#*
\mkautorange[postpro]{text}#*
\mkautorange[postpro][itempostpro]{text}#*
\mkautorange*{text}#*
\mkautorange*[postpro]{text}#*
\mkautorange*[postpro][itempostpro]{text}#*
\mkfirstpage{text}#*
\mkfirstpage[postpro]{text}#*
\mkfirstpage[postpro][itempostpro]{text}#*
\mkfirstpage*{text}#*
\mkfirstpage*[postpro]{text}#*
\mkfirstpage*[postpro][itempostpro]{text}#*
\rangelen{rangefield}#*
\DeclareNumChars{characters}#*
\DeclareNumChars*{characters}#*
\DeclareRangeChars{characters}#*
\DeclareRangeChars*{characters}#*
\DeclareRangeCommands{cmds}#*
\DeclareRangeCommands*{cmds}#*
\DeclarePageCommands{cmds}#*
\DeclarePageCommands*{cmds}#*
\NumCheckSetup{code}#*
\NumcheckSetup{code}#S
\NumsCheckSetup{code}#*
\PagesCheckSetup{code}#*
\DeclareBabelToExplLanguageMapping{babel language}{expl language}#*
\UndeclareBabelToExplLanguageMapping{babel language}#*
\DeclareCaseLangs{languages}#*
\DeclareCaseLangs*{languages}#*
\BibliographyWarning{message%text}#*
\pagetrackertrue#*
\pagetrackerfalse#*
\citetrackertrue#*
\citetrackerfalse#*
\backtrackertrue#*
\backtrackerfalse#*

## 4.7 Punctuation and Spacing ##
\newblock#*
\newunit#*
\finentry#*
\setunit{punctuation}#*
\setunit*{punctuation}#*
\printunit{punctuation}#*
\printunit*{punctuation}#*
\setpunctfont{cmd}#*
\resetpunctfont#*
\ifpunct{true}{false}#*
\ifterm{true}{false}#*
\ifpunctmark{character}{true}{false}#*
\ifprefchar{true}{false}#*

\adddot#*
\addcomma#*
\addsemicolon#*
\addcolon#*
\addperiod#*
\addexclam#*
\addquestion#*
\isdot#*
\nopunct#*

\unspace#*
\addspace#*
\addnbspace#*
\addthinspace#*
\addnbthinspace#*
\addlowpenspace#*
\addhighpenspace#*
\addlpthinspace#*
\addhpthinspace#*
\addabbrvspace#*
\addabthinspace#*
\adddotspace#*
\addslash#*

\DeclarePrefChars{characters}#*
\DeclarePrefChars*{characters}#*
\DeclareAutoPunctuation{characters}#*
\DeclareCapitalPunctuation{characters}#*
\DeclarePunctuationPairs{identifier}{characters}#*
\DeclareQuotePunctuation{characters}#*
\uspunctuation#*
\stdpunctuation#*

\bibsentence#*
\midsentence#*
\midsentence*#*

## 4.8 Localization Strings ##
\bibstring{string key}#*
\bibstring[wrapper]{string key}#*
\biblstring{string key}#*
\biblstring[wrapper]{string key}#*
\bibsstring{string key}#*
\bibsstring[wrapper]{string key}#*
\bibcpstring{string key}#*
\bibcpstring[wrapper]{string key}#*
\bibcplstring{string key}#*
\bibcplstring[wrapper]{string key}#*
\bibcpsstring{string key}#*
\bibcpsstring[wrapper]{string key}#*
\bibucstring{string key}#*
\bibucstring[wrapper]{string key}#*
\bibuclstring{string key}#*
\bibuclstring[wrapper]{string key}#*
\bibucsstring{string key}#*
\bibucsstring[wrapper]{string key}#*
\biblcstring{string key}#*
\biblcstring[wrapper]{string key}#*
\biblclstring{string key}#*
\biblclstring[wrapper]{string key}#*
\biblcsstring{string key}#*
\biblcsstring[wrapper]{string key}#*
\bibxstring{string key}#*
\bibxstring[wrapper]{string key}#*
\bibxlstring{string key}#*
\bibxlstring[wrapper]{string key}#*
\bibxsstring{string key}#*
\bibxsstring[wrapper]{string key}#*
\mainlang#S
\textmainlang{text}#*
\texouterlang{text}#*
\DeclareBibstringSet{name}{key1,key2,...}#*
\UndeclareBibstringSet{name}#*
\UndeclareBibstringSets#*
\DeclareBibstringSetFormat{name}{code}#*
\UneclareBibstringSetFormat{name}#*

## 4.9 Localization Modules ##
\DeclareLanguageMapping{language}{file}#*
\DeclareLanguageMappingSuffix{suffix}#*

## 4.10 Formatting Commands ##
\mkbibemph{text}#*
\mkbibitalic{text}#*
\mkbibbold{text}#*
\mkbibquote{text}#*
\mkbibparens{text}#*
\mkbibbrackets{text}#*
\bibopenparen#*
\bibcloseparen#*
\bibopenbracket#*
\bibclosebracket#*
\mkbibfootnote{text}#*
\mkbibfootnotetext{text}#*
\mkbibendnote{text}#*
\mkbibendnotetext{text}#*
\bibfootnotewrapper{text}#*
\bibendnotewrapper{text}#*
\mkbibsuperscript{text}#*
\mkbibmonth{integer}#*
\mkbibseason{string}#*
\mkyearzeros{integer}#*
\mkmonthzeros{integer}#*
\mkdayzeros{integer}#*
\mktimezeros{integer}#*
\forcezerosy{integer}#*
\forcezerosmdt{integer}#*
\stripzeros{integer}#*

\labelnumberwidth#*
\labelalphawidth#*
\themaxextraalpha#*
\themaxextradate#*
\themaxextraname#*
\themaxextratitle#*
\themaxextratitleyear#*
\themaxnames#*
\theminnames#*
\themaxitems#*
\theminitems#*
\theinstcount#*
\thecitetotal#*
\thecitecount#*
\themulticitetotal#*
\themulticitecount#*
\thelisttotal#*
\thelistcount#*
\theliststart#*
\theliststop#*
\currentlang#*
\currentfield#*
\currentlist#*
\currentname#*

\AtBeginRefsection{code}#*
\AtNextRefsection{code}#*
\AtFollowingRefsections{code}#*
\AtBeginBibliography{code}#*
\AtBeginShorthands{code}#*
\AtBeginBiblist{biblistname}{code}#*
\AtEveryBibitem{code}#*
\AtEveryLositem{code}#*
\AtEveryBiblistitem{biblistname}{code}#*
\AtNextBibliography{code}#*
\AtUsedriver{code}#*
\AtUsedriver*{code}#*
\AtEveryCite{code}#*
\AtEveryCitekey{code}#*
\AtEveryMultiCite{code}#*
\AtNextCite{code}#*
\AtEachCitekey{code}#*
\AtNextCitekey{code}#*
\AtNextMultiCite{code}#*
\AtVolcite{code}#*
\AtVolcite*{code}#*
\AtDataInput{code}#*
\AtDataInput[entrytype]{code}#*
\UseBibitemHook#*
\UseUsedriverHook#*
\UseEveryCiteHook#*
\UseEveryCitekeyHook#*
\UseEveryMultiCiteHook#*
\UseNextCiteHook#*
\UseNextCitekeyHook#*
\UseNextMultiCiteHook#*
\UseVolciteHook#*
\DeferNextCitekeyHook#*
\AtEveryEntrykey{code}{success}{failure}#*

## 4.11 Hints and Caveats ##
\DeclareUniquenameTemplate{specification}#*
\DeclareUniquenameTemplate[name]{specification}#*
\DeclareNamehashTemplate{specification}#*
\DeclareNamehashTemplate[name]{specification}#*

# miscellaneous
\actualoperator#*
\begrelateddelimmultivolume#*
\BiblatexHungarianWarningOff#*
\BiblatexLatvianWarningOff#*
\BiblatexSplitbibDefernumbersWarningOff#*
\biburlsetup#*
\blxcitecmd{name}{prenote}{postnote}{citekey%plain}{punct}#*
\blxciteicmd{name}{prenote}{postnote}{citekey%plain}{punct}#*
\blxendmcites#*
\blxmciteicmd{multicitecount}{<name>}{prenote}{postnote}{citekey%plain}{punct}#*
\blxmcites{multicitetotal}{multiprenote}{multipostnote}#*
\iffinalcitedelim{true}{false}#*
\iftextcitepunct{true}{false}#*
\mkbibindexentry{entry}{text}#*
\mkbibindexfield{entry}{text}#*
\mkbibindexname{family name}{given name}{prefix}{suffix}#*
\mkbibindexsubentry{csname1}{csname2}#*
\mkdaterangecomp{datetype}#*
\mkdaterangecompextra{datetype}#*
\mkdaterangefull{short|long}{datetype}#*
\mkdaterangefullextra{short|long}{datetype}#*
\mkdaterangeiso{datetype}#*
\mkdaterangeisoextra{datetype}#*
\mkdaterangelong{datetype}#*
\mkdaterangelongextra{datetype}#*
\mkdaterangeshort{datetype}#*
\mkdaterangeshortextra{datetype}#*
\mkdaterangeterse{datetype}#*
\mkdaterangeterseextra{datetype}#*
\mkdaterangetrunc{short|long}{datetype}#*
\mkdaterangetruncextra{short|long}{datetype}#*
\mkdaterangeyear{datetype}#*
\mkdaterangeyearextra{datetype}#*
\mkdaterangeymd{datetype}#*
\mkdaterangeymdextra{datetype}#*
\mkrelatedstringtext{text}#*
\mktimehh{number}#*
\multivolcitecmd#*
\shorthandwidth#*
\shortjournalwidth#*
\shortserieswidth#*
\subentryoperator#*
\thetextcitecount#*
\thetextcitemaxnames#*
\thetextcitetotal#*
\volcitecmd#*

# valid but superfluous aliases
\Fnotecite[postnote%text]{bibid}#SC
\Fnotecite[prenote%text][postnote%text]{bibid}#SC
\Fnotecite{bibid}#SC
\Footcite[postnote%text]{bibid}#SC
\Footcite[prenote%text][postnote%text]{bibid}#SC
\Footcite{bibid}#SC
\Footcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#SC
\Footcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#SC
\Footcites(pre%text)(post%text){bibid}{bibid}#SC
\Footcites(post%text){bibid}{bibid}#SC
\Footcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#SC
\Footcites[post%text]{bibid}[post%text]{bibid}#SC
\Footcites{bibid}{bibid}#SC
\Footcitetext[postnote%text]{bibid}#SC
\Footcitetext[prenote%text][postnote%text]{bibid}#SC
\Footcitetext{bibid}#SC
\Footcitetexts(post%text){bibid}{bibid}#SC
\Footcitetexts(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#SC
\Footcitetexts(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#SC
\Footcitetexts(pre%text)(post%text){bibid}{bibid}#SC
\Footcitetexts[post%text]{bibid}[post%text]{bibid}#SC
\Footcitetexts[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#SC
\Footcitetexts{bibid}{bibid}#SC

### biblatex-abnt v4.0 ###
#ifOption:style=abnt
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from abnt.bbx
ittitles#true,false
scbib#true,false
nosl#true,false
nosn#true,false
noslsn#true,false
repeattitles#true,false
repeatfirstfields#true,false
repeatfields#true,false
usedashes#true,false
slashdaterange#true,false
indent#true,false
extradate#true,false
extrayear#true,false
dateyear#true,false
datemonth#true,false
justify#true,false
pretty#true,false
oldspacing#true,false
citecount#true,false
# from abnt.cbx
sccite#true,false
accite#true,false
#endkeyvals
# from abnt.bbx
#include:xpatch
\FirstWordUpper{text}#S
\FirstWordSC{text}#S
\FirstWordLCSC{text}#S
\traceparam{arg}#S
\paramL#S
\traceparamA#S
\traceparamB#S
\traceparamS#S
\traceparamC{arg}#S
\traceparamD{arg}#S
\traceparamE#S
\smartuppercase{text}#S
\smartlowercase{text}#S
\smartlcsc{text}#S
\smartsc{text}#S
\UpperOrSC{text}#S
\NormalOrSC{text}#S
\iffieldregex{field}{regex}{true}{false}#S
\iffieldendswithpunct{field}{true}{false}#S
\IfGivenIsInitial{arg1}{arg2}#S
\multinamedelimorig#S
\finalnamedelimorig#S
\abntnum{number}#S
\bibnameunderscore#S
\nopunctdash#S
\mkdaterangeyearmonth#S
# from abnt.cbx
\UpperOrSCCite{text}#S
\NormalOrSCCite{text}#S
\NormalOrACCiteOrSCCite{text}#S
\IfGivenIsInit{arg1}{arg2}#S
\origmkbibnamefamily#S
\origmkbibnamegiven#S
\origmkbibnameprefix#S
\origmkbibnamesuffix#S
\FirstWord{text}#S
\addapud#S
\apud{bibid}{bibid}#C
\apud(post%text){bibid}{bibid}#*C
\apud(pre%text)(post%text){bibid}{bibid}#C
\apud(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\apud[post%text]{bibid}[post%text]{bibid}#*C
\apud[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\apud(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\plaincite[prenote%text][postnote%text]{bibid}#SC
\plaincite[postnote%text]{bibid}#SC
\plaincite{bibid}#SC
\citelastname[prenote%text][postnote%text]{bibid}#SC
\citelastname[postnote%text]{bibid}#SC
\citelastname{bibid}#SC
\textapud{bibid}{bibid}#C
\textapud{bibid}[post%text]{bibid}#*C
\textapud[post%text]{bibid}{bibid}#*C
\textapud[post%text]{bibid}[post%text]{bibid}#C
\textapud[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\citeyearorsh*[prenote%text][postnote%text]{bibid}#SC
\citeyearorsh*[postnote%text]{bibid}#SC
\citeyearorsh*{bibid}#SC
#endif

#ifOption:style=abnt-ibid
# loads abnt.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from abnt.bbx
ittitles#true,false
scbib#true,false
nosl#true,false
nosn#true,false
noslsn#true,false
repeattitles#true,false
repeatfirstfields#true,false
repeatfields#true,false
usedashes#true,false
slashdaterange#true,false
indent#true,false
extradate#true,false
extrayear#true,false
dateyear#true,false
datemonth#true,false
justify#true,false
pretty#true,false
oldspacing#true,false
citecount#true,false
# from abnt.cbx
sccite#true,false
accite#true,false
#endkeyvals
# from abnt.bbx
#include:xpatch
\FirstWordUpper{text}#S
\FirstWordSC{text}#S
\FirstWordLCSC{text}#S
\traceparam{arg}#S
\paramL#S
\traceparamA#S
\traceparamB#S
\traceparamS#S
\traceparamC{arg}#S
\traceparamD{arg}#S
\traceparamE#S
\smartuppercase{text}#S
\smartlowercase{text}#S
\smartlcsc{text}#S
\smartsc{text}#S
\UpperOrSC{text}#S
\NormalOrSC{text}#S
\iffieldregex{field}{regex}{true}{false}#S
\iffieldendswithpunct{field}{true}{false}#S
\IfGivenIsInitial{arg1}{arg2}#S
\multinamedelimorig#S
\finalnamedelimorig#S
\abntnum{number}#S
\bibnameunderscore#S
\nopunctdash#S
\mkdaterangeyearmonth#S
# from abnt-ibid.cbx
\UpperOrSCCite{text}#S
\NormalOrSCCite{text}#S
\IfInitial{arg1}{arg2}{arg3}#S
\origmkbibnamefamily#S
\origmkbibnamegiven#S
\origmkbibnameprefix#S
\origmkbibnamesuffix#S
\mkidem{arg}#S
\mkibid{arg}#S
\mkopcit{arg}#S
\mkloccit{arg}#S
\addapud#S
\apud{bibid}{bibid}#C
\apud(post%text){bibid}{bibid}#*C
\apud(pre%text)(post%text){bibid}{bibid}#C
\apud(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\apud[post%text]{bibid}[post%text]{bibid}#*C
\apud[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\apud(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=abnt-numeric
# loads abnt.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from abnt.bbx
ittitles#true,false
scbib#true,false
nosl#true,false
nosn#true,false
noslsn#true,false
repeattitles#true,false
repeatfirstfields#true,false
repeatfields#true,false
usedashes#true,false
slashdaterange#true,false
indent#true,false
extradate#true,false
extrayear#true,false
dateyear#true,false
datemonth#true,false
justify#true,false
pretty#true,false
oldspacing#true,false
citecount#true,false
# from abnt-numeric.cbx
comp#true,false
#endkeyvals
# from abnt.bbx
#include:xpatch
\FirstWordUpper{text}#S
\FirstWordSC{text}#S
\FirstWordLCSC{text}#S
\traceparam{arg}#S
\paramL#S
\traceparamA#S
\traceparamB#S
\traceparamS#S
\traceparamC{arg}#S
\traceparamD{arg}#S
\traceparamE#S
\smartuppercase{text}#S
\smartlowercase{text}#S
\smartlcsc{text}#S
\smartsc{text}#S
\UpperOrSC{text}#S
\NormalOrSC{text}#S
\iffieldregex{field}{regex}{true}{false}#S
\iffieldendswithpunct{field}{true}{false}#S
\IfGivenIsInitial{arg1}{arg2}#S
\multinamedelimorig#S
\finalnamedelimorig#S
\abntnum{number}#S
\bibnameunderscore#S
\nopunctdash#S
\mkdaterangeyearmonth#S
#endif

### biblatex-accursius v1.0 ###
#ifOption:style=accursius
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
itapunctuation#true,false
nourlinrunning#true,false
authoryearstyle#true,false
scauthor#true,false
revname#true,false
authortypeparens#true,false
editionroman#true,false
shortjournal#true,false
publocformat=#publocyear,locpubyear,loccolonpub
jourvolnumdate=#allcommas,numslashdate,biblatex
iusminimal#true,false
iusshorthand#true,false
noportal#true,false
noportalurlinrunning#true,false
absolutelynoportalurl#true,false
#endkeyvals
# from accursius.bbx
\mkbibsc{arg}#S
\mkidem{arg}#S
# from accursius.cbx
\ifcitesingletitle#S
\citedhref{arg}#S
#endif

### biblatex-acmart v0.1 ###
#ifOption:style=acmauthoryear
# from acmauthoryear.bbx
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
# loads software.bbx
#include:xurl
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
halid#true,false
swhid#true,false
shortswhid#true,false
swlabels#true,false
vcs#true,false
license#true,false
addendum#true,false
crossrefexpansion=#verbose,conditional
#endkeyvals
# from acmauthoryear.cbx
#include:xpatch
\citeyearpar[prenote%text][postnote%text]{bibid}#*C
\citeyearpar[postnote%text]{bibid}#*C
\citeyearpar{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet{bibid}#*C
#endif

#ifOption:style=acmnumeric
# from acmnumeric.bbx
# loads trad-plain.bbx
\volumenumberdelim#*
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
# loads software.bbx
#include:xurl
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
halid#true,false
swhid#true,false
shortswhid#true,false
swlabels#true,false
vcs#true,false
license#true,false
addendum#true,false
crossrefexpansion=#verbose,conditional
#endkeyvals
#endif

### biblatex-ams v0.1 ###
#ifOption:style=ams-alphabetic
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false
#endkeyvals
#endif

#ifOption:style=ams-numeric
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false
#endkeyvals
#endif

### biblatex-archaeologie v2.4.5 ###
#ifOption:style=archaeologie
#include:ulem
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from archaeologie.bbx
bibancient#true,false
bibcorpora#true,false
lstabbrv#true,false
lstlocations#true,false
lstpublishers#true,false
bibfullname#true,false
scshape#true,false
edby#true,false
publisher#true,false
translation#true,false
yearseries#true,false
width=##L
counter#true,false
jstor#true,false
arachne#true,false
zenon#true,false
urn#true,false
biblabel=#plain,bold,brackets,parens
inreferencesasfullcite#true,false
eventdatelanguage#true,false
# from archaeologie.cbx
citeauthorformat=#initials,full,family,firstfulltheninitials,firstfullthenfamily
seenote#true,false
yearinparens#true,false
nametracker#true,false
#endkeyvals
# from archaeologie.bbx
\archDate#S
\archVersion#S
\archaeologieversion#*
\archaeologiedate#*
\labwidthsameline#*
\labwidthsamelineVALUE#S
\archaeologieoptions#*
\archaeologieoptions[plain]%|#*
\seperator#*
\maintitlepunct#*
\locationdelim#*
\relateddelimmultivolume#*
\volnumdelim#*
\yearnumdelim#*
\jourvoldelim#*
\bibdatesubseqesep#*
\bibdaterangesepx{arg}#*
\begin{fullexpotherlanguage}{language}#*
\end{fullexpotherlanguage}#*
# from archaeologie.cbx
\labelyeardelim#*
\citeauthorformatVALUE#S
\citetranslator[prenote%text][postnote%text]{bibid}#C
\citetranslator[postnote%text]{bibid}#C
\citetranslator{bibid}#C
\citetranslator*[prenote%text][postnote%text]{bibid}#C
\citetranslator*[postnote%text]{bibid}#C
\citetranslator*{bibid}#C
#endif

### biblatex-archaeology v2.2 ###
#ifOption:style=aefkw
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=afwl
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=amit
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=archa
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=dguf
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=dguf-alt
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=dguf-apa
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=eaz
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=eaz-alt
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=foe
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=jb-halle
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=jb-kreis-neuss
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=karl
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
\ifuselabeltitle{true}{false}#*
#endif

#ifOption:style=kunde
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=maja
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=mpk
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=mpkoeaw
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=niedersachsen
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=nnu
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=offa
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgk-inline
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgk-numeric
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgk-verbose
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
\ifuselabeltitle{true}{false}#*
#endif

#ifOption:style=rgk-inline-old
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgk-numeric-old
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
\ifuselabeltitle{true}{false}#*
#endif

#ifOption:style=rgk-verbose-old
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgzm-inline
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgzm-inline
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=rgzm-verbose
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=ufg-muenster-inline
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=ufg-muenster-numeric
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=ufg-muenster-verbose
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
\ifuselabeltitle{true}{false}#*
#endif

#ifOption:style=volkskunde
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=zaak
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

#ifOption:style=zaes
#include:biblatex-archaeology
\archaeobibstyletitle#*
\archaeocitestyletitle#*
#endif

### biblatex-apa v9.15 ###
#ifOption:style=apa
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

### biblatex-apa6 v8.5 ###
#ifOption:style=apa6
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from apa6.bbx
apamaxprtauth=%<number%>
#endkeyvals
# from apa6.bbx
\apanum{arg}#S
\apashortdash#S
\begrelateddelimreviewof#S
\maxprtauth#S
\mkdaterangeapalong{arg}
\mkdaterangeapalongextra{arg}#S
# from apa6.cbx
\citeresetapa#S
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

### biblatex-arthistory-bonn v1.2 ###
#ifOption:style=arthistory-bonn
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from arthistory-bonn.bbx
width=##L
publisher#true,false
jstor#true,false
urn#true,false
arthist#true,false
enddot#true,false
pagesfull#true,false
# from arthistory-bonn.cbx
firstcitefull#true,false
allnamesfamilygiven#true,false
namelinked#true,false
#endkeyvals
# from arthistory-bonn.bbx
#include:csquotes
\arthistoryversion#S
\arthistorydate#S
\labwidthsameline#*
\titleaddondelim#*
\volnumdelim#*
\jourvoldelim#*
\volissuedelim#*
\exhibbibdaterangesep#*
# from arthistory-bonn.cbx
#include:xpatch
#endif

### biblatex-bath v7.0 ###
#ifOption:style=bath
# from bath.bbx
#include:xpatch
#include:xstring
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
nonodate#true,false
#endkeyvals
\Version#S
\dononameyeardelim#*
\mknoyeardaterangefull{arg1}{arg2}#*
\mknoyeardaterangetrunc{arg1}{arg2}#*
\ifrelatedloop{true}{false}#*
\explanatorynote#*
\parliamentarytype#*
#endif

### biblatex-caspervector v0.3.5 ###
#ifOption:style=caspervector
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
utf8#true,false
gbk#true,false
cparen#true,false
#endkeyvals
#endif

#ifOption:style=caspervector-ay
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
utf8#true,false
gbk#true,false
cparen#true,false
#endkeyvals
#endif

### biblatex-chem v1.1z ###
#ifOption:style=chem-acs
# from chem-acs.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
chaptertitle#true,false
pageranges#true,false
biblabel=#parens,brackets,plain,dot
#endkeyvals
#endif

#ifOption:style=chem-angew
# from chem-angew.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
chaptertitle#true,false
pageranges#true,false
biblabel=#parens,brackets,plain,dot
#endkeyvals
\mkbibnocomma{arg}#*
# from chem-angew.cbx
\mkbibsuperbracket{arg}#*
#endif

#ifOption:style=chem-biochem
# from chem-biochem.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
chaptertitle#true,false
pageranges#true,false
biblabel=#parens,brackets,plain,dot
#endkeyvals
#endif

#ifOption:style=chem-rsc
# from chem-rsc.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
chaptertitle#true,false
pageranges#true,false
biblabel=#parens,brackets,plain,dot
#endkeyvals
\mkgroupeddigits{arg}#*
#endif

### biblatex-claves v1.2.0 ###
#ifOption:bibstyle=claves
#include:xpatch
\AddBiblatexClavis{abbrev}
\multiclavesseparator#*
\clavisseparator#*
\clavisformat{text}#*
\citeallclaves
\clavesadddashinset
#endif

### biblatex-dw v1.7 ###
#ifOption:style=authortitle-dw
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from standard-dw.bbx
acronyms#true,false
shorthandinbib#true,false
shorthandwidth=##L
shortjournal#true,false
terselos#true,false
xref#true,false
pagetotal#true,false
journalnumber=#standard,afteryear,date
bernhard#true,false
series=#standard,afteryear,beforeedition
seriesformat=#standard,parens
# from authortitle-dw.bbx
annotation#true,false
edbyidem#true,false
editionstring#true,false
edsuper#true,false
idembib#true,false
library#true,false
nolocation#true,false
nopublisher#true,false
oldauthor#true,false
origfields#true,false
pseudoauthor#true,false
origfieldsformat=#parens,brackets,punct
namefont=#smallcaps,italic,bold,normal
firstnamefont=#smallcaps,italic,bold,normal
idemfont=#smallcaps,italic,bold,normal
ibidemfont=#smallcaps,italic,bold,normal
idembibformat=#idem,dash
editorstring=#parens,brackets,normal
editorstringfont=#normal,namefont
# from standard-dw.cbx
citedas#true,false
edstringincitations#true,false
omiteditor#true,false
shorthandibid#true,false
citeauthor=#namefont,namefontfoot,normalfont
citeauthorname=#normal,firstfull,full
ibidpage#true,false
pageref#true,false
citepages=#permit,suppress,omit,separate
# from authortitle-dw.cbx
addyear#true,false
firstfull#true,false
inreference=#normal,full
#endkeyvals
# from standard-dw.bbx
\shorthandsep#*
\jourvolstring#*
\jourvolnumsep#*
\journumstring#*
\seriespunct#*
\sernumstring#*
\shorthandpunct#*
\shorthandinbibpunct#*
# from authortitle-dw.bbx
\titleaddonpunct#*
\locationdatepunct#*
\locationpublisherpunct#*
\publisherdatepunct#*
\origfieldspunct#*
\bibleftpseudo#*
\bibrightpseudo#*
\bibrevsdnamedelim#*
\bibmultinamedelim#*
\bibfinalnamedelim#*
\annotationfont#*
\libraryfont#*
\mkidem{arg}#*
# from standard-dw.cbx
\citenamepunct#*
\citerevsdnamedelim#*
\citemultinamedelim#*
\citefinalnamedelim#*
\textcitesdelim#*
\mkibid{arg}#*
# from authortitle-dw.cbx
\titleyeardelim#*
#endif

#ifOption:style=footnote-dw
# loads authortitle-dw.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from standard-dw.bbx
acronyms#true,false
shorthandinbib#true,false
shorthandwidth=##L
shortjournal#true,false
terselos#true,false
xref#true,false
pagetotal#true,false
journalnumber=#standard,afteryear,date
bernhard#true,false
series=#standard,afteryear,beforeedition
seriesformat=#standard,parens
# from authortitle-dw.bbx
annotation#true,false
edbyidem#true,false
editionstring#true,false
edsuper#true,false
idembib#true,false
library#true,false
nolocation#true,false
nopublisher#true,false
oldauthor#true,false
origfields#true,false
pseudoauthor#true,false
origfieldsformat=#parens,brackets,punct
namefont=#smallcaps,italic,bold,normal
firstnamefont=#smallcaps,italic,bold,normal
idemfont=#smallcaps,italic,bold,normal
ibidemfont=#smallcaps,italic,bold,normal
idembibformat=#idem,dash
editorstring=#parens,brackets,normal
editorstringfont=#normal,namefont
# from standard-dw.cbx
citedas#true,false
edstringincitations#true,false
omiteditor#true,false
shorthandibid#true,false
citeauthor=#namefont,namefontfoot,normalfont
citeauthorname=#normal,firstfull,full
ibidpage#true,false
pageref#true,false
citepages=#permit,suppress,omit,separate
#endkeyvals
# from standard-dw.bbx
\shorthandsep#*
\jourvolstring#*
\jourvolnumsep#*
\journumstring#*
\seriespunct#*
\sernumstring#*
\shorthandpunct#*
\shorthandinbibpunct#*
# from authortitle-dw.bbx
\titleaddonpunct#*
\locationdatepunct#*
\locationpublisherpunct#*
\publisherdatepunct#*
\origfieldspunct#*
\bibleftpseudo#*
\bibrightpseudo#*
\bibrevsdnamedelim#*
\bibmultinamedelim#*
\bibfinalnamedelim#*
\annotationfont#*
\libraryfont#*
\mkidem{arg}#*
# from standard-dw.cbx
\citenamepunct#*
\citerevsdnamedelim#*
\citemultinamedelim#*
\citefinalnamedelim#*
\textcitesdelim#*
\mkibid{arg}#*
# from footnote-dw.cbx
\mkfootnotecite{arg}#*
\mkparencite{arg}#*
\footnotecheck#*
#endif

### biblatex-enc v1.0 ###
#ifOption:style=enc
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from enc.bbx
annotatedBibliography#true,false
# from enc.cbx
postnote=#afterparen,inparen
#endkeyvals
# from enc.bbx
\thebibitem#*
\thelositem#*
\begin{theshorthands}
\end{theshorthands}
# from enc.cbx
\mkibid{arg}#*
#endif

### biblatex-ext v0.16 ###
# all ext- styles load ext-biblatex-aux.def and ext-standard.bbx
#ifOption:style=ext-numeric
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-numeric-comp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-numeric-verb
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-alphabetic
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-alphabetic-verb
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

# all ext-authoryear- styles load ext-authoryear-common.bbx which loads ext-dashed-common.bbx
#ifOption:style=ext-authoryear
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-comp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-ibid
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-ecomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-iecomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-terse
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-tcomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-tecomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-ticomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authoryear-tiecomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

# all ext-authortitle- styles load ext-authortitle-common.bbx which loads ext-dashed-common.bbx
#ifOption:style=ext-authortitle
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authortitle-comp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authortitle-ibid
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authortitle-icomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authortitle-terse
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authortitle-tcomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authortitle-ticomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose-ibid
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose-note
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose-inote
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose-trad1
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose-trad2
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-verbose-trad3
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

# all ext-authornumber- styles load ext-authortitle-common.bbx which loads ext-dashed-common.bbx
#ifOption:style=ext-authornumber
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authornumber
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authornumber-comp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authornumber-ecomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authornumber-terse
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authornumber-tcomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

#ifOption:style=ext-authornumber-tecomp
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

### biblatex-fiwi v1.7 ###
#ifOption:style=fiwi
#include:ragged2e
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from fiwi.bbx
ignoreaddendum=#true,false,cite,bib,both
ignoreforeword=#true,false,cite,bib,both
ignoreafterword=#true,false,cite,bib,both
ignoreintroduction=#true,false,cite,bib,both
ignoreparatext=#true,false,cite,bib,both
publisher#true,false
parensvolume#true,false
script#true,false
actor#true,false
ignorearticle#true,false
partofcited#true,false
germ#true,false
translatedas#true,false
directorreplace#true,false
noseries#true,false
series#true,false
nopublisher#true,false
parensfilmnote#true,false
filmruntime#true,false
citeprefix#true,false
yearatbeginning#true,false
origyearwithyear#true,false
origyearsuperscript#true,false
pages=#true,false,cite,bib,both
origcite=#true,false,superscript
# from fiwi.cbx
filmindex=#true,complete
splitfilmindex#true,false
titleindex=#true,subitem,both
fullcitefilm#true,false
compactcite#true,false
citefilm=#normal,country,full,complete
xindy#true,false
#endkeyvals
# from fiwi.bbx
\filmruntime#*
\nopublisher#*
\noseries#*
\nociteprefix#*
\ignoreaddendumtrue
\ignoreaddendumfalse
\ignoreforewordtrue
\ignoreforewordfalse
\ignoreafterwordtrue
\ignoreafterwordfalse
\ignoreintroductiontrue
\ignoreintroductionfalse
\ignorepublisherfalse
\ignorepublishertrue
\ignoreaddresstrue
\ignoreaddressfalse
\ignorelocationtrue
\ignorelocationfalse
\ifpseudo{true}{false}#*
\mkfinalnamedelimfirst{text}#*
\mkibid{text}#*
\film{text}
# from fiwi.cbx
\fullcitefilm#*
\completecitefilm#*
\sortentry{arg}#*
\xindy#*
\citets{bibid}{bibid}#*C
\citets(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citets[post%text]{bibid}[post%text]{bibid}#*C
\citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citets{bibid}{bibid}#*C
\Citets(post%text){bibid}{bibid}#*C
\Citets(pre%text)(post%text){bibid}{bibid}#*C
\Citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Citets[post%text]{bibid}[post%text]{bibid}#*C
\Citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citealts{bibid}{bibid}#*C
\citealts(post%text){bibid}{bibid}#*C
\citealts(pre%text)(post%text){bibid}{bibid}#*C
\citealts(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citealts[post%text]{bibid}[post%text]{bibid}#*C
\citealts[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citealts(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citealts{bibid}{bibid}#*C
\Citealts(post%text){bibid}{bibid}#*C
\Citealts(pre%text)(post%text){bibid}{bibid}#*C
\Citealts(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Citealts[post%text]{bibid}[post%text]{bibid}#*C
\Citealts[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citealts(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\mkbibindextruename{arg1}{arg2}{arg3}{arg4}#*
\inparencite{bibid}#C
\inparencite[postnote%text]{bibid}#C
\inparencite[prenote%text][postnote%text]{bibid}#C
\citealtnoibidem{bibid}#*C
\citealtnoibidem[postnote%text]{bibid}#*C
\citealtnoibidem[prenote%text][postnote%text]{bibid}#*C
\citetnoibidem{bibid}#*C
\citetnoibidem[postnote%text]{bibid}#*C
\citetnoibidem[prenote%text][postnote%text]{bibid}#*C
\citeepisode{bibid}#C
\citefilm{bibid}#C
\citecfilm{bibid}#C
\citefullfilm{bibid}#C
\citefilmnoindex{bibid}#*C
#endif

#ifOption:style=fiwi2
# from fiwi2.bbx
# loads fiwi-yearbeginning.bbx (which loads fiwi.bbx)
#include:ragged2e
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from fiwi.bbx
ignoreaddendum=#true,false,cite,bib,both
ignoreforeword=#true,false,cite,bib,both
ignoreafterword=#true,false,cite,bib,both
ignoreintroduction=#true,false,cite,bib,both
ignoreparatext=#true,false,cite,bib,both
publisher#true,false
parensvolume#true,false
script#true,false
actor#true,false
ignorearticle#true,false
partofcited#true,false
germ#true,false
translatedas#true,false
directorreplace#true,false
noseries#true,false
series#true,false
nopublisher#true,false
parensfilmnote#true,false
filmruntime#true,false
citeprefix#true,false
yearatbeginning#true,false
origyearwithyear#true,false
origyearsuperscript#true,false
pages=#true,false,cite,bib,both
origcite=#true,false,superscript
# from fiwi2.cbx (loads fiwi.cbx)
filmindex=#true,complete
splitfilmindex#true,false
titleindex=#true,subitem,both
fullcitefilm#true,false
compactcite#true,false
citefilm=#normal,country,full,complete
xindy#true,false
#endkeyvals
# from fiwi.bbx
\filmruntime#*
\nopublisher#*
\noseries#*
\nociteprefix#*
\ignoreaddendumtrue
\ignoreaddendumfalse
\ignoreforewordtrue
\ignoreforewordfalse
\ignoreafterwordtrue
\ignoreafterwordfalse
\ignoreintroductiontrue
\ignoreintroductionfalse
\ignorepublisherfalse
\ignorepublishertrue
\ignoreaddresstrue
\ignoreaddressfalse
\ignorelocationtrue
\ignorelocationfalse
\ifpseudo{true}{false}#*
\mkfinalnamedelimfirst{text}#*
\mkibid{text}#*
\film{text}
# from fiwi2.cbx (loads fiwi.cbx)
\fullcitefilm#*
\completecitefilm#*
\sortentry{arg}#*
\xindy#*
\citets{bibid}{bibid}#*C
\citets(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citets[post%text]{bibid}[post%text]{bibid}#*C
\citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citets{bibid}{bibid}#*C
\Citets(post%text){bibid}{bibid}#*C
\Citets(pre%text)(post%text){bibid}{bibid}#*C
\Citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Citets[post%text]{bibid}[post%text]{bibid}#*C
\Citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citealts{bibid}{bibid}#*C
\citealts(post%text){bibid}{bibid}#*C
\citealts(pre%text)(post%text){bibid}{bibid}#*C
\citealts(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citealts[post%text]{bibid}[post%text]{bibid}#*C
\citealts[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citealts(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citealts{bibid}{bibid}#*C
\Citealts(post%text){bibid}{bibid}#*C
\Citealts(pre%text)(post%text){bibid}{bibid}#*C
\Citealts(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Citealts[post%text]{bibid}[post%text]{bibid}#*C
\Citealts[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Citealts(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\mkbibindextruename{arg1}{arg2}{arg3}{arg4}#*
\inparencite{bibid}#C
\inparencite[postnote%text]{bibid}#C
\inparencite[prenote%text][postnote%text]{bibid}#C
\citealtnoibidem{bibid}#*C
\citealtnoibidem[postnote%text]{bibid}#*C
\citealtnoibidem[prenote%text][postnote%text]{bibid}#*C
\citetnoibidem{bibid}#*C
\citetnoibidem[postnote%text]{bibid}#*C
\citetnoibidem[prenote%text][postnote%text]{bibid}#*C
\citeepisode{bibid}#C
\citefilm{bibid}#C
\citecfilm{bibid}#C
\citefullfilm{bibid}#C
\citefilmnoindex{bibid}#*C
#endif

### biblatex-gb7714-2015 v1.1m ###
#ifOption:style=gb7714-2015
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015.bbx
citexref#true,false
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-2015.cbx
gblabelref#true,false
gbcitecomp#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-2015.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
# from gb7714-2015.cbx
\mkbibleftborder#*
\mkbibrightborder#*
\mkbibsuperbracket{text}#*
\mkbibsuperscriptusp{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=gb7714-2015ay
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015ay.bbx
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-2015ay.cbx
gblabelref#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-2015ay.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealnoathor#*
\dealsortlan#*
\bibitemindent#*
\therefnumeric#*
\biblabelbox#*
\biblabelextend#*
\setaligngbnumeric#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
\locnopubdelim#*
# from gb7714-2015ay.cbx
\mkbibleftborder#*
\mkbibrightborder#*
\compextradelim#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citets{bibid}{bibid}#*C
\citets(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citets[post%text]{bibid}[post%text]{bibid}#*C
\citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=gb7714-2015ms
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015ms.bbx
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-2015ms.cbx (loads gb7714-2015.cbx)
gblabelref#true,false
gbcitecomp#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-2015ms.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\localsetchinesecode#*
\aftertransdelim#*
# from gb7714-2015ms.cbx (loads gb7714-2015.cbx)
\mkbibleftborder#*
\mkbibrightborder#*
\mkbibsuperbracket{text}#*
\mkbibsuperscriptusp{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=gb7714-2015mx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015mx.bbx
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
#endkeyvals
# from gb7714-2015mx.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealnoathor#*
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\aftertransdelim#*
\setaystylesection{number}
# from gb7714-2015mx.cbx
\mkbibsuperbracket{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
#endif

#ifOption:style=gb7714-CCNU
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-CCNU.bbx (loads gb7714-2015)
CCNUpunctcn#true,false
# from gb7714-2015.bbx
citexref#true,false
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-CCNU.cbx (loads gb7714-2015.cbx)
gblabelref#true,false
gbcitecomp#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-CCNU.bbx (loads gb7714-2015)
\gbpunctdot#*
\gbpunctdotlanen#*
\gbpunctmark#*
\gbpunctcomma#*
\gbpunctcommalanen#*
\gbpunctcolon#*
\gbpunctcolonlanen#*
\gbpunctsemicolon#*
\gbpunctsemicolonlanen#*
\gbpunctparenl#*
\gbpunctparenr#*
\execpuncten#*
# from gb7714-2015.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
\locnopubdelim#*
# from gb7714-CCNU.cbx (loads gb7714-2015.cbx)
\mkbibleftborder#*
\mkbibrightborder#*
\mkbibsuperbracket{text}#*
\mkbibsuperscriptusp{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=gb7714-NWAFU
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-NWAFU.bbx (loads gb7714-2015.bbx)
citexref#true,false
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-NWAFU.cbx (loads gb7714-2015ay.cbx)
gblabelref#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-NWAFU.bbx (loads gb7714-2015.bbx)
\nwafubibfont#*
# from gb7714-2015.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
\locnopubdelim#*
# from gb7714-NWAFU.cbx (loads gb7714-2015ay.cbx)
\mkbibleftborder#*
\mkbibrightborder#*
\compextradelim#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citets{bibid}{bibid}#*C
\citets(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citets[post%text]{bibid}[post%text]{bibid}#*C
\citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=gb7714-SEU
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-SEU.bbx (loads gb7714-2015)
citexref#true,false
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-SEU.cbx (loads gb7714-2015.cbx)
gblabelref#true,false
gbcitecomp#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-SEU.bbx (loads gb7714-2015)
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
\locnopubdelim#*
# from gb7714-SEU.cbx (loads gb7714-2015.cbx)
\mkbibleftborder#*
\mkbibrightborder#*
\mkbibsuperbracket{text}#*
\mkbibsuperscriptusp{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=chinese-erj
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from chinese-erj.bbx (loads gb7714-2015ay.bbx)
gbpunctcn#true,false
# from gb7714-2015ay.bbx
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfootbibfmt#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from chinese-erj.cbx (loads gb7714-2015ay.cbx)
gbcitepunctcn#true,false
# from gb7714-2015ay.cbx
gblabelref#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from chinese-erj.bbx (loads gb7714-2015ay.bbx)
#include:mfirstuc
\gbpunctdot#*
\gbpunctmark#*
\gbpunctcomma#*
\gbpunctcommalanen#*
\gbpunctcolon#*
\gbpunctcolonlanen#*
\gbpunctsemicolon#*
\gbpunctttl#*
\gbpunctttr#*
\execerjpuncten#*
\thenumberwithoutzero#*
# from gb7714-2015ay.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\BracketLift#*
\gbleftparen#*
\gbrightparen#*
\gbleftbracket#*
\gbrightbracket#*
\execgbfootbibfmt#*
\SlashFont#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealnoathor#*
\dealsortlan#*
\bibitemindent#*
\therefnumeric#*
\biblabelextend#*
\setaligngbnumeric#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
\locnopubdelim#*
# from chinese-erj.cbx (loads gb7714-2015ay.cbx)
\gbpunctmarkcite#*
\gbpunctsemicoloncite#*
\gbpunctparenlcite#*
\gbpunctparenrcite#*
\exegbpunctencite#*
# from gb7714-2015ay.cbx
\mkbibleftborder#*
\mkbibrightborder#*
\compextradelim#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citets{bibid}{bibid}#*C
\citets(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citets[post%text]{bibid}[post%text]{bibid}#*C
\citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

### biblatex-german-legal v003 ###
#ifOption:style=german-legal-book
#include:xpatch
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
edsuper#true,false
switchprefix#true,false
#endkeyvals
\commentator{bibid}#C
# loads ext-authortitle.bbx and ext-authortitle.cbx
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

### biblatex-greifswald v1 ###
#ifOption:style=greifswald
\greifswaldindent#L
## loads ext-authoryear style
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

### biblatex-ieee v1.3f ###
#ifOption:style=ieee
\mkpagegrouped{text}#*
\mkonepagegrouped{text}#*
#endif
#ifOption:style=ieee-alphabetic
\mkpagegrouped{text}#*
\mkonepagegrouped{text}#*
#endif

### biblatex-iso690 v0.4.3 ###
#ifOption:style=iso-alphabetic
# loads iso.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from iso.bbx
spacecolon#true,false
pagetotal#true,false
shortnumeration#true,false
articlepubinfo#true,false
currentlang#true,false
noenddot#true,false
bibacrosc#true,false
familynamesc#true,false
givennamesfirst#true,false
#endkeyvals
# from iso.bbx
#include:xpatch
\stdidentifierspunct#*
\dateaddonpunct#*
\numerationpunct#*
\addspacecolon#*
\familynameformat{text}#*
\mainlangbibstring{string}#*
\mainlangbibstring[wrapper]{string}#*
\mainlangbiblstring{string}#*
\mainlangbiblstring[wrapper]{string}#*
\mainlangbibsstring{string}#*
\mainlangbibsstring[wrapper]{string}#*
\mkmlpagetotal{text}#*
\mkmlpagetotal[pagination]{text}#*
\mkmlpageprefix{prefix}#*
\mkmlpageprefix[pagination]{prefix}#*
\addspcolon#*
\mkopenendeddaterange#*
\mkmultinamedelim#*
\mkfinalnamedelim#*
\mknamealias#*
\mksortnamealias#*
\mainlangbibstringcolon#*
#endif

#ifOption:style=iso-authortitle
# loads iso.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from iso.bbx
spacecolon#true,false
pagetotal#true,false
shortnumeration#true,false
articlepubinfo#true,false
currentlang#true,false
noenddot#true,false
bibacrosc#true,false
familynamesc#true,false
givennamesfirst#true,false
#endkeyvals
# from iso.bbx
#include:regexpatch
\stdidentifierspunct#*
\dateaddonpunct#*
\numerationpunct#*
\addspacecolon#*
\familynameformat{text}#*
\mainlangbibstring{string}#*
\mainlangbibstring[wrapper]{string}#*
\mainlangbiblstring{string}#*
\mainlangbiblstring[wrapper]{string}#*
\mainlangbibsstring{string}#*
\mainlangbibsstring[wrapper]{string}#*
\mkmlpagetotal{text}#*
\mkmlpagetotal[pagination]{text}#*
\mkmlpageprefix{prefix}#*
\mkmlpageprefix[pagination]{prefix}#*
\addspcolon#*
\mkopenendeddaterange#*
\mkmultinamedelim#*
\mkfinalnamedelim#*
\mknamealias#*
\mksortnamealias#*
\mainlangbibstringcolon#*
#endif

#ifOption:style=iso-authoryear
# loads iso.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from iso.bbx
spacecolon#true,false
pagetotal#true,false
shortnumeration#true,false
articlepubinfo#true,false
currentlang#true,false
noenddot#true,false
bibacrosc#true,false
familynamesc#true,false
givennamesfirst#true,false
#endkeyvals
# from iso-authoryear.bbx
\ifdatehasyearonly{true}{false}#*
\iforigdatehasyearonly{true}{false}#*
# from iso.bbx
#include:regexpatch
\stdidentifierspunct#*
\dateaddonpunct#*
\numerationpunct#*
\addspacecolon#*
\familynameformat{text}#*
\mainlangbibstring{string}#*
\mainlangbibstring[wrapper]{string}#*
\mainlangbiblstring{string}#*
\mainlangbiblstring[wrapper]{string}#*
\mainlangbibsstring{string}#*
\mainlangbibsstring[wrapper]{string}#*
\mkmlpagetotal{text}#*
\mkmlpagetotal[pagination]{text}#*
\mkmlpageprefix{prefix}#*
\mkmlpageprefix[pagination]{prefix}#*
\addspcolon#*
\mkopenendeddaterange#*
\mkmultinamedelim#*
\mkfinalnamedelim#*
\mknamealias#*
\mksortnamealias#*
\mainlangbibstringcolon#*
#endif

#ifOption:style=iso-numeric
# loads iso.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from iso.bbx
spacecolon#true,false
pagetotal#true,false
shortnumeration#true,false
articlepubinfo#true,false
currentlang#true,false
noenddot#true,false
bibacrosc#true,false
familynamesc#true,false
givennamesfirst#true,false
#endkeyvals
# from iso.bbx
#include:regexpatch
\stdidentifierspunct#*
\dateaddonpunct#*
\numerationpunct#*
\addspacecolon#*
\familynameformat{text}#*
\mainlangbibstring{string}#*
\mainlangbibstring[wrapper]{string}#*
\mainlangbiblstring{string}#*
\mainlangbiblstring[wrapper]{string}#*
\mainlangbibsstring{string}#*
\mainlangbibsstring[wrapper]{string}#*
\mkmlpagetotal{text}#*
\mkmlpagetotal[pagination]{text}#*
\mkmlpageprefix{prefix}#*
\mkmlpageprefix[pagination]{prefix}#*
\addspcolon#*
\mkopenendeddaterange#*
\mkmultinamedelim#*
\mkfinalnamedelim#*
\mknamealias#*
\mksortnamealias#*
\mainlangbibstringcolon#*
#endif

### biblatex-juradiss v0.23 ###
#ifOption:style=biblatex-juradiss
# loads authortitle-dw.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from standard-dw.bbx
acronyms#true,false
shorthandinbib#true,false
shorthandwidth=##L
shortjournal#true,false
terselos#true,false
xref#true,false
pagetotal#true,false
journalnumber=#standard,afteryear,date
bernhard#true,false
series=#standard,afteryear,beforeedition
seriesformat=#standard,parens
# from authortitle-dw.bbx
annotation#true,false
edbyidem#true,false
editionstring#true,false
edsuper#true,false
idembib#true,false
library#true,false
nolocation#true,false
nopublisher#true,false
oldauthor#true,false
origfields#true,false
pseudoauthor#true,false
origfieldsformat=#parens,brackets,punct
namefont=#smallcaps,italic,bold,normal
firstnamefont=#smallcaps,italic,bold,normal
idemfont=#smallcaps,italic,bold,normal
ibidemfont=#smallcaps,italic,bold,normal
idembibformat=#idem,dash
editorstring=#parens,brackets,normal
editorstringfont=#normal,namefont
# from standard-dw.cbx
citedas#true,false
edstringincitations#true,false
omiteditor#true,false
shorthandibid#true,false
citeauthor=#namefont,namefontfoot,normalfont
citeauthorname=#normal,firstfull,full
ibidpage#true,false
pageref#true,false
citepages=#permit,suppress,omit,separate
# from authortitle-dw.cbx
addyear#true,false
firstfull#true,false
inreference=#normal,full
#endkeyvals
# from standard-dw.bbx
\shorthandsep#*
\jourvolstring#*
\jourvolnumsep#*
\journumstring#*
\seriespunct#*
\sernumstring#*
\shorthandpunct#*
\shorthandinbibpunct#*
# from authortitle-dw.bbx
\titleaddonpunct#*
\locationdatepunct#*
\locationpublisherpunct#*
\publisherdatepunct#*
\origfieldspunct#*
\bibleftpseudo#*
\bibrightpseudo#*
\bibrevsdnamedelim#*
\bibmultinamedelim#*
\bibfinalnamedelim#*
\annotationfont#*
\libraryfont#*
\mkidem{arg}#*
# from biblatex-juradiss.cbx
\qverweis{label}#r
#endif

### biblatex-jura2 v0.4 ###
#ifOption:style=jura2
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from jura2.bbx
citedbytitle#true,false
howcited#true,false
bearbeiterin#true,false
fshowcited#true,false
# from jura2.cbx
citedbypage#true,false
#endkeyvals
# from jura2.cbx
\oldpostnotedelim#S
\mkpostnote{arg}#*
\footcite[(%<postnote:prefix%>)%<postnote:stem%>]{%<bibid%>}
# loads ext-authortitle-ibid.bbx and ext-authortitle-ibid.cbx
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

### biblatex-lncs v0.5 ###
#ifOption:style=lncs
# from lncs.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
acronym#true,false
series=#short,full,no
conference=#long,full,acronym
#endkeyvals
#endif

### biblatex-lni v0.6 ###
#ifOption:style=LNI
# from LNI.bbx
\LNIversion#S
\LNIdate#S
\aftertitledelim#*
#endif

### biblatex-manuscripts-philology v2.1.2 ###
#ifOption:bibstyle=manuscripts
#include:xpatch
\shcite{bibid}#C
\shcite[postnote%text]{bibid}#C
\shcite[prenote%text][postnote%text]{bibid}#C
\detailscite{bibid}#C
\detailscite[postnote%text]{bibid}#C
\detailscite[prenote%text][postnote%text]{bibid}#C
\detailscites{bibid}{bibid}#C
\detailscites(post%text){bibid}{bibid}#*C
\detailscites(pre%text)(post%text){bibid}{bibid}#C
\detailscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\detailscites[post%text]{bibid}[post%text]{bibid}#*C
\detailscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\detailscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\collectionshelfmarkpunct#*
\datingpagespunct#*
\librarycollectionpunct#*
\mkcolumns{text}#*
\mklayer{text}#*
\mkcolumnslayer{text}#*
\mklocation{text}#*
\mkmanuscriptdescriptionlabel{text}#*
\mkmanuscriptdescriptionlabelparagraphed{text}#*
\mkshcite{text}#*
\locationlibrarypunct#*
\manuscriptdescriptionlabelpunct#*
\moreinterpunct#*
\pagetotalpagespunct#*
\columnslayerpunct#*
\multidetailscitedelim#*
\recto#*
\verso#*
\manuscriptaddshortened{arg}#*
#endif
#ifOption:bibstyle=manuscripts-noautoshorthand
#include:xpatch
\shcite{bibid}#C
\shcite[postnote%text]{bibid}#C
\shcite[prenote%text][postnote%text]{bibid}#C
\detailscite{bibid}#C
\detailscite[postnote%text]{bibid}#C
\detailscite[prenote%text][postnote%text]{bibid}#C
\detailscites{bibid}{bibid}#C
\detailscites(post%text){bibid}{bibid}#*C
\detailscites(pre%text)(post%text){bibid}{bibid}#C
\detailscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\detailscites[post%text]{bibid}[post%text]{bibid}#*C
\detailscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\detailscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\collectionshelfmarkpunct#*
\datingpagespunct#*
\librarycollectionpunct#*
\mkcolumns{text}#*
\mklayer{text}#*
\mkcolumnslayer{text}#*
\mklocation{text}#*
\mkmanuscriptdescriptionlabel{text}#*
\mkmanuscriptdescriptionlabelparagraphed{text}#*
\mkshcite{text}#*
\locationlibrarypunct#*
\manuscriptdescriptionlabelpunct#*
\moreinterpunct#*
\pagetotalpagespunct#*
\columnslayerpunct#*
\multidetailscitedelim#*
\recto#*
\verso#*
\manuscriptaddshortened{arg}#*
#endif

### biblatex-mla v2.0 ###
#ifOption:style=mla-strict
# loads mla.cbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from mla-strict.bbx
annotation#true,false
showlocation#true,false
longdash#true,false
noremoteinfo#true,false
isan#true,false
ismn#true,false
isrn#true,false
issn#true,false
# from mla.cbx
firstlonghand#true,false
nofullfootnote#true,false
mancitepar#true,false
footnoterulestrict#true,false
mladraft
#endkeyvals
# from mla-strict.bbx
\openrangeformat{arg}#*
\openrangemark#*
\mlanamedash#*
# from mla.cbx
\splitfootnoterule#S
\pagefootnoterule#S
\mlasymbolfootnote#S
\themladraftnote#S
\headlesscite[prenote%text][postnote%text]{bibid}#C
\headlesscite[postnote%text]{bibid}#C
\headlesscite{bibid}#C
\headlessfullcite[prenote%text][postnote%text]{bibid}#C
\headlessfullcite[postnote%text]{bibid}#C
\headlessfullcite{bibid}#C
\titleandsubtitle[prenote%text][postnote%text]{bibid}#*C
\titleandsubtitle[postnote%text]{bibid}#*C
\titleandsubtitle{bibid}#*C
#endif

#ifOption:style=mla
# loads mla-strict.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from mla-strict.bbx
annotation#true,false
showlocation#true,false
longdash#true,false
noremoteinfo#true,false
isan#true,false
ismn#true,false
isrn#true,false
issn#true,false
# from mla.cbx
firstlonghand#true,false
nofullfootnote#true,false
mancitepar#true,false
footnoterulestrict#true,false
mladraft
#endkeyvals
# from mla-strict.bbx
\openrangeformat{arg}#*
\openrangemark#*
\mlanamedash#*
# from mla.cbx
\splitfootnoterule#S
\pagefootnoterule#S
\mlasymbolfootnote#S
\themladraftnote#S
\headlesscite[prenote%text][postnote%text]{bibid}#C
\headlesscite[postnote%text]{bibid}#C
\headlesscite{bibid}#C
\headlessfullcite[prenote%text][postnote%text]{bibid}#C
\headlessfullcite[postnote%text]{bibid}#C
\headlessfullcite{bibid}#C
\titleandsubtitle[prenote%text][postnote%text]{bibid}#*C
\titleandsubtitle[postnote%text]{bibid}#*C
\titleandsubtitle{bibid}#*C
#endif

#ifOption:style=mla-new
# this just loads mla style
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from mla-strict.bbx
annotation#true,false
showlocation#true,false
longdash#true,false
noremoteinfo#true,false
isan#true,false
ismn#true,false
isrn#true,false
issn#true,false
# from mla.cbx
firstlonghand#true,false
nofullfootnote#true,false
mancitepar#true,false
footnoterulestrict#true,false
mladraft
#endkeyvals
# from mla-strict.bbx
\openrangeformat{arg}#*
\openrangemark#*
\mlanamedash#*
# from mla.cbx
\splitfootnoterule#S
\pagefootnoterule#S
\mlasymbolfootnote#S
\themladraftnote#S
\headlesscite[prenote%text][postnote%text]{bibid}#C
\headlesscite[postnote%text]{bibid}#C
\headlesscite{bibid}#C
\headlessfullcite[prenote%text][postnote%text]{bibid}#C
\headlessfullcite[postnote%text]{bibid}#C
\headlessfullcite{bibid}#C
\titleandsubtitle[prenote%text][postnote%text]{bibid}#*C
\titleandsubtitle[postnote%text]{bibid}#*C
\titleandsubtitle{bibid}#*C
#endif

### biblatex-nature v1.3d ###
#ifOption:style=nature
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
intitle#true,false
#endkeyvals
#endif

### biblatex-nejm v0.5 ###
#ifOption:style=nejm
# from nejm.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articledoi#true,false
articlein#true,false
printlang#true,false
#endkeyvals
\biblatexnejmversionbbx#S
\biblatexnejmpackagenamebbx#S
\biblatexnejmsvnbbx#S
#endif

### oscola v1.7 ###
#ifOption:style=oscola
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from oscola.bbx
caseshorthands#true,false
ecli=#yes,no,only
ibidstyle=#lc,uc
shortindex#true,false
# from oscola.cbx
eutreaty#true,false
#endkeyvals
# from oscola.bbx
\oldbibnamedelima#S
\oldbibnamedelimb#S
\oldbibnamedelimc#S
\oldbibnamedelimd#S
\oldbibnamedelimi#S
\bbxinitsep#*
\bibyearwatershed#*
\nameaddonpseud#*
\subtypemag#*
\subtypenewsp#*
\subtypeclassic#*
\subtypebiblical#*
\subtypeearlybook#*
\subtypevideo#*
\entrytypearchive#*
\subtypevolume#*
\subtypeonline#*
\subtypedatabase#*
\subtypeblog#*
\subtypelistmessage#*
\subtypebooklike#*
\subtypepublicdocument#*
\authortypeanon#*
\authortypeunsure#*
\authortyperedundant#*
\authortypealternate#*
\authortypejournal#*
\subtypeintro#*
\subtypeexcerpt#*
\subtypenone#*
\edtypecorp#*
\entrytypeper#*
\entrytypemanual#*
\entrytypecoll#*
\entrytypebook#*
\subtypeprimarylegislation#*
\subtypesecondarylegislation#*
\subtypecourtrules#*
\entrytyperef#*
\entrytypeproc#*
\entrytypereport#*
\entrytypebooklet#*
\entrytypemisc#*
\entrytypeonline#*
\entrytypevideo#*
\entrytypeaudio#*
\entrytypebookinbook#*
\entrytypearticle#*
\entrytypelegislation#*
\entrytypeletter#*
\entrytypeperformance#*
\optionaddoriginal#*
\optionnoreprints#*
\optionorigfirst#*
\optiontransfromorig#*
\optionorigtransas#*
\optiondoubledate#*
\noplace#*
\nopublisher#*
\officialjournaltitle#*
\ojspecedtitle#*
\ecrreporttitle#*
\commission#*
\Commission#*
\pcijrep#*
\explanatorynote#*
\eudirective#*
\euregulation#*
\eudecision#*
\treatysubtype#*
\comdocsubtype#*
\jurisechr#*
\eutreaty#*
\casenote#*
\pagemarkings#*
\paragraphmarkings#*
\paragraphtext#*
\seriesa#*
\echrreports#*
\decisionsandreports#*
\collectionofdecisions#*
\parliamentarytype#*
\houseofcommons#*
\houseoflords#*
\undoctype#*
\extracitedelim#*
\casenotetext#*
\firstpublishedstr#*
\legalstarturl#*
\legalendurl#*
\paratextformatted{text}#*
\csusebibmacro{name}#*
\forbbxrange#*
\rangesplit{arg}#*
\formatpostnote{text}#*
\ifnumeralfirst{arg1}{arg2}{arg3}#*
\ifnumeralsfirst{arg1}{arg2}{arg3}#*
\numeraljustfirst{arg1}{arg2}{arg3}#*
\siganddate{arg}#*
\treatypartysep#*
\SetStandardIndices#*
\DeclareIndexAssociation{category}{index}
\ShowIndexAssociation{category}#*
\legislationindex#*
\iflistcontains{arg1}{arg2}{true}{false}#*
\printindexearly
\printindexearly[name]
# from oscola.cbx
\DNI
\reponly[prenote%text][postnote%text]{bibid}#*C
\reponly[postnote%text]{bibid}#*C
\reponly{bibid}#*C
\footciteref[prenote%text][postnote%text]{bibid}#*C
\footciteref[postnote%text]{bibid}#*C
\footciteref{bibid}#*C
\dopipedlist#*
\setuppostnotes#*
\postnotefirst#*
\postnotesecond#*
\citeinindex[prenote%text][postnote%text]{bibid}#C
\citeinindex[postnote%text]{bibid}#C
\citeinindex{bibid}#C
\citeinindexnum[prenote%text][postnote%text]{bibid}#*C
\citeinindexnum[postnote%text]{bibid}#*C
\citeinindexnum{bibid}#*C
\indexonly[prenote%text][postnote%text]{bibid}#C
\indexonly[postnote%text]{bibid}#C
\indexonly{bibid}#C
#endif

### biblatex-oxref v3.4 ###
#ifOption:style=oxalph
# loads oxyear bibliography style
#include:xpatch
#include:xstring
#include:graphicx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
anon=#literal,long,short
bookseries=#in,out
court-plain#true,false
ecli=#yes,only,no
isourls#true,false
issuedate-plain#true,false
issuestyle=#slash,colon,comma,parens
mergedate=#maximum,compact,basic,minimum,year,false
nolocation
nonodate#true,false
nopublisher
norelatedin#true,false
relationpunct=#period,comma,semicolon,colon,space
thesis=#in,out,plain
timefirst#true,false
usenametitles#true,false
#endkeyvals
# from oxref.bbx
\biburlpunctskip#*
\cacasetitlepunct#*
\casenote#*
\casenotetext#*
\collectionofdecisions#*
\collectionshelfmarkpunct#*
\columnslayerpunct#*
\commission#*
\Commission#*
\datingpagespunct#*
\decisionsandreports#*
\DeclareAbbrEndChars{characters}#*
\echrreports#*
\ecrreporttitle#*
\explanatorynote#*
\ifabbrev{field}{true}{false}#*
\iflistcontains{list}{string}#*
\legreport#*
\librarycollectionpunct#*
\locationlibrarypunct#*
\mkbibnametitle{text}#*
\mkrawpageprefix#*
\mkrawpageprefix[type]#*
\mkusbibordinal{number}#*
\officialjournaltitle#*
\ojspecedtitle#*
\oxrefand#*
\oxrefanon#*
\pagetotalpagespunct#*
\paragraphmarkings#*
\parliamentarytype#*
\recordseriespunct#*
\recto#*
\seriesa#*
\siganddate{arg}#*
\subtypecourtrules#*
\subtypenewsp#*
\subtypeprimarylegislation#*
\thebiburlpunctpenalty#*
\thelocpubpairs#*
\thenamepairs#*
\titlebyauthordelim#*
\treatypartysep#*
\treatysubtype#*
\uscasetitlepunct#*
\Version#S
\verso#*
# from oxyear.bbx
\iflabeldateisanydate{true}{false}#*
\iflabeldateispubstate{true}{false}#*
\mknoyeardaterangefull{arg1}{arg2}#*
\mknoyeardaterangetrunc{arg1}{arg2}#*
#endif

#ifOption:style=oxyear
# loads oxref bibliography style
#include:xpatch
#include:xstring
#include:graphicx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
anon=#literal,long,short
bookseries=#in,out
court-plain#true,false
ecli=#yes,only,no
isourls#true,false
issuedate-plain#true,false
issuestyle=#slash,colon,comma,parens
mergedate=#maximum,compact,basic,minimum,year,false
nolocation
nonodate#true,false
nopublisher
norelatedin#true,false
relationpunct=#period,comma,semicolon,colon,space
thesis=#in,out,plain
timefirst#true,false
usenametitles#true,false
#endkeyvals
# from oxref.bbx
\biburlpunctskip#*
\cacasetitlepunct#*
\casenote#*
\casenotetext#*
\collectionofdecisions#*
\collectionshelfmarkpunct#*
\columnslayerpunct#*
\commission#*
\Commission#*
\datingpagespunct#*
\decisionsandreports#*
\DeclareAbbrEndChars{characters}#*
\echrreports#*
\ecrreporttitle#*
\explanatorynote#*
\ifabbrev{field}{true}{false}#*
\iflistcontains{list}{string}#*
\legreport#*
\librarycollectionpunct#*
\locationlibrarypunct#*
\mkbibnametitle{text}#*
\mkrawpageprefix#*
\mkrawpageprefix[type]#*
\mkusbibordinal{number}#*
\officialjournaltitle#*
\ojspecedtitle#*
\oxrefand#*
\oxrefanon#*
\pagetotalpagespunct#*
\paragraphmarkings#*
\parliamentarytype#*
\recordseriespunct#*
\recto#*
\seriesa#*
\siganddate{arg}#*
\subtypecourtrules#*
\subtypenewsp#*
\subtypeprimarylegislation#*
\thebiburlpunctpenalty#*
\thelocpubpairs#*
\thenamepairs#*
\titlebyauthordelim#*
\treatypartysep#*
\treatysubtype#*
\uscasetitlepunct#*
\Version#S
\verso#*
# from oxyear.bbx
\iflabeldateisanydate{true}{false}#*
\iflabeldateispubstate{true}{false}#*
\mknoyeardaterangefull{arg1}{arg2}#*
\mknoyeardaterangetrunc{arg1}{arg2}#*
#endif

#ifOption:style=oxnotes
# loads oxref bibliography style
#include:xpatch
#include:xstring
#include:graphicx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
anon=#literal,long,short
bookseries=#in,out
court-plain#true,false
ecli=#yes,only,no
isourls#true,false
issuedate-plain#true,false
issuestyle=#slash,colon,comma,parens
nolocation
nopublisher
norelatedin#true,false
relationpunct=#period,comma,semicolon,colon,space
scnames#true,false
thesis=#in,out,plain
timefirst#true,false
usenametitles#true,false
#endkeyvals
# from oxref.bbx
\biburlpunctskip#*
\cacasetitlepunct#*
\casenote#*
\casenotetext#*
\collectionofdecisions#*
\collectionshelfmarkpunct#*
\columnslayerpunct#*
\commission#*
\Commission#*
\datingpagespunct#*
\decisionsandreports#*
\DeclareAbbrEndChars{characters}#*
\echrreports#*
\ecrreporttitle#*
\explanatorynote#*
\ifabbrev{field}{true}{false}#*
\iflistcontains{list}{string}#*
\legreport#*
\librarycollectionpunct#*
\locationlibrarypunct#*
\mkbibnametitle{text}#*
\mkrawpageprefix#*
\mkrawpageprefix[type]#*
\mkusbibordinal{number}#*
\officialjournaltitle#*
\ojspecedtitle#*
\oxrefand#*
\oxrefanon#*
\pagetotalpagespunct#*
\paragraphmarkings#*
\parliamentarytype#*
\recordseriespunct#*
\recto#*
\seriesa#*
\siganddate{arg}#*
\subtypecourtrules#*
\subtypenewsp#*
\subtypeprimarylegislation#*
\thebiburlpunctpenalty#*
\thelocpubpairs#*
\thenamepairs#*
\titlebyauthordelim#*
\treatypartysep#*
\treatysubtype#*
\uscasetitlepunct#*
\Version#S
\verso#*
#endif

#ifOption:style=oxnum
# loads oxref bibliography style
#include:xpatch
#include:xstring
#include:graphicx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
anon=#literal,long,short
bookseries=#in,out
court-plain#true,false
ecli=#yes,only,no
isourls#true,false
issuedate-plain#true,false
issuestyle=#slash,colon,comma,parens
nolocation
nopublisher
norelatedin#true,false
relationpunct=#period,comma,semicolon,colon,space
scnames#true,false
thesis=#in,out,plain
timefirst#true,false
usenametitles#true,false
#endkeyvals
# from oxref.bbx
\biburlpunctskip#*
\cacasetitlepunct#*
\casenote#*
\casenotetext#*
\collectionofdecisions#*
\collectionshelfmarkpunct#*
\columnslayerpunct#*
\commission#*
\Commission#*
\datingpagespunct#*
\decisionsandreports#*
\DeclareAbbrEndChars{characters}#*
\echrreports#*
\ecrreporttitle#*
\explanatorynote#*
\ifabbrev{field}{true}{false}#*
\iflistcontains{list}{string}#*
\legreport#*
\librarycollectionpunct#*
\locationlibrarypunct#*
\mkbibnametitle{text}#*
\mkrawpageprefix#*
\mkrawpageprefix[type]#*
\mkusbibordinal{number}#*
\officialjournaltitle#*
\ojspecedtitle#*
\oxrefand#*
\oxrefanon#*
\pagetotalpagespunct#*
\paragraphmarkings#*
\parliamentarytype#*
\recordseriespunct#*
\recto#*
\seriesa#*
\siganddate{arg}#*
\subtypecourtrules#*
\subtypenewsp#*
\subtypeprimarylegislation#*
\thebiburlpunctpenalty#*
\thelocpubpairs#*
\thenamepairs#*
\titlebyauthordelim#*
\treatypartysep#*
\treatysubtype#*
\uscasetitlepunct#*
\Version#S
\verso#*
#endif

### biblatex-philosophy v1.9.8f ###
#ifOption:style=philosophy-classic
\sdcite{bibid}#C
\footcitet{bibid}#C
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c,\printbibliography
relatedformat=#semicolon,parens,brackets
publocformat=#publocyear,locpubyear,loccolonpub
volnumformat=#strings,parens,plain
volumeformat=#arabic,roman,romanscRoman
editionformat=#arabic,roman,romansc,Roman,superscript
scauthors=#bib,cite,bibcite,citefn,bibcitefn,all
lowscauthors#true,false
shorthandintro#true,false
inbeforejournal#true,false
classical#true,false
library#true,false
annotation#true,false
latinemph#true,false
square#true,false
nodate#true,false
#endkeyvals
\annotationfont#*
\libraryfont#*
\volnumpunct#*
\editorstrgdelim#*
#endif

#ifOption:style=philosophy-modern
\sdcite{bibid}#C
\footcitet{bibid}#C
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c,\printbibliography
relatedformat=#semicolon,parens,brackets
publocformat=#publocyear,locpubyear,loccolonpub
volnumformat=#strings,parens,plain
volumeformat=#arabic,roman,romanscRoman
editionformat=#arabic,roman,romansc,Roman,superscript
scauthors=#bib,cite,bibcite,citefn,bibcitefn,all
lowscauthors#true,false
shorthandintro#true,false
inbeforejournal#true,false
classical#true,false
library#true,false
annotation#true,false
latinemph#true,false
square#true,false
nodate#true,false
yearleft#true,false
restoreclassic#true,false
#endkeyvals
\annotationfont#*
\libraryfont#*
\volnumpunct#*
\editorstrgdelim#*
#endif

#ifOption:style=philosophy-verbose
\ccite{bibid}#C
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c,\printbibliography
relatedformat=#semicolon,parens,brackets
publocformat=#publocyear,locpubyear,loccolonpub
volnumformat=#strings,parens,plain
volumeformat=#arabic,roman,romanscRoman
editionformat=#arabic,roman,romansc,Roman,superscript
scauthors=#bib,cite,bibcite,citefn,bibcitefn,all
lowscauthors#true,false
shorthandintro#true,false
inbeforejournal#true,false
classical#true,false
library#true,false
annotation#true,false
latinemph#true,false
iviemph#true,false
commacit#true,false
#endkeyvals
\annotationfont#*
\libraryfont#*
\volnumpunct#*
\editorstrgdelim#*
#endif

### biblatex-phys v1.1b ###
#ifOption:style=phys
# from phys.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
chaptertitle#true,false
pageranges#true,false
biblabel=#superscript,brackets
#endkeyvals
\mkibid{arg}#*
#endif

### biblatex-publist v2.14 ###
#ifOption:style=publist
# from publist.bbx
\ExecutePublistOptions{options%keyvals}
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c,\ExecutePublistOptions#c
plauthorname=%<surname%>
plauthorfirstname=%<first name%>
plauthornameprefix=%<von-part%>
plauthorhandling=#omit,highlight
annotations=%<comma list%>
nameorder=#family-given,given-family
fixyear#true,false
hlyear#true,false
marginyear#true,false
plsorting=%<sorting scheme%>
plauthorfirstinit#true,false
citinfo#true,false
jifinfo#true,false
oainfo=#simple,verbose,none
oasymbol#true,false
prinfo#true,false
linktitles=#all,eprint,doi,url,isbn,issn,none
#endkeyvals
# options that can't be set with \ExecutePublistOptions
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
pubstateextra#true,false
plnumbering=#global,local,global-descending,local-descending,none
#endkeyvals
\begin{plnumgroup}
\end{plnumgroup}
\setplnum{integer}
\plauthorname{surname}
\plauthorname[first name]{surname}
\plauthorname[first name][von part]{surname}
\plnameomission#*
\plmarginyear{text}#*
\plyearhl{text}#*
\plauthorhl{text}#*
\bplopenoa#*
\bplcloseoa#*
\plextrainfosep#*
\extralabelnumberwidth#*
\shiftplnum{integer}
\publistbasestyle#*
\plisbnlink{ISBN%URL}#*U
\plissnlink{ISSN%URL}#*U
\mkbibdesc{number}#*
\mkbibsecstart{number}#*
\thenonplauthors#S
\thenonpleditors#S
\theplauthor#S
\thepleditor#S
\theplauthors#S
\thepleditors#S
\therealliststop#S
\thenonplauthor#S
\thenonpleditor#S
\ExecuteDepPublistOptions{arg}#S
\thebplitems#S
\thebplsecitems#S
\thebplbgitems#S
\theplnumgroup#S
\resetplnumgroup#S
\GetTotalCount
\GetSectionCount
\GetSectionCount[section number]
\mkbplannot#*
\bplannot#*
\theannotsymb#S
\GetAnnotSymbol{category}
\SetAnnotSymbols{comma list}
\DefineEPrintURL{eprint type}{URL}#U
# from publist.cbx
\citeitem[prenote%text][postnote%text]{bibid}#*C
\citeitem[postnote%text]{bibid}#*C
\citeitem{bibid}#C
\citesecitem[prenote%text][postnote%text]{bibid}#*C
\citesecitem[postnote%text]{bibid}#*C
\citesecitem{bibid}#C
\citesecitem*{bibid}#C
\citeitemrange{bibid}{bibid}#C
\citesecitemrange{bibid}{bibid}#C
\citesecitemrange*{bibid}{bibid}#C
\itemrangesep#*
\shiftciteitem{integer}
\mkrefdesc{number}#*
\secitemsecref#*
\theprevcrefsection#S
#endif

#ifOption:bibstyle=publist
# from publist.bbx
\ExecutePublistOptions{options%keyvals}
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c,\ExecutePublistOptions#c
plauthorname=%<surname%>
plauthorfirstname=%<first name%>
plauthornameprefix=%<von-part%>
plauthorhandling=#omit,highlight
annotations=%<comma list%>
nameorder=#family-given,given-family
fixyear#true,false
hlyear#true,false
marginyear#true,false
plsorting=%<sorting scheme%>
plauthorfirstinit#true,false
citinfo#true,false
jifinfo#true,false
oainfo=#simple,verbose,none
oasymbol#true,false
prinfo#true,false
linktitles=#all,eprint,doi,url,isbn,issn,none
#endkeyvals
# options that can't be set with \ExecutePublistOptions
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
pubstateextra#true,false
plnumbering=#global,local,global-descending,local-descending,none
#endkeyvals
\begin{plnumgroup}
\end{plnumgroup}
\setplnum{integer}
\plauthorname{surname}
\plauthorname[first name]{surname}
\plauthorname[first name][von part]{surname}
\plnameomission#*
\plmarginyear{text}#*
\plyearhl{text}#*
\plauthorhl{text}#*
\bplopenoa#*
\bplcloseoa#*
\plextrainfosep#*
\extralabelnumberwidth#*
\shiftplnum{integer}
\publistbasestyle#*
\plisbnlink{ISBN%URL}#*U
\plissnlink{ISSN%URL}#*U
\mkbibdesc{number}#*
\mkbibsecstart{number}#*
\thenonplauthors#S
\thenonpleditors#S
\theplauthor#S
\thepleditor#S
\theplauthors#S
\thepleditors#S
\therealliststop#S
\thenonplauthor#S
\thenonpleditor#S
\ExecuteDepPublistOptions{arg}#S
\thebplitems#S
\thebplsecitems#S
\thebplbgitems#S
\theplnumgroup#S
\resetplnumgroup#S
\GetTotalCount
\GetSectionCount
\GetSectionCount[section number]
\mkbplannot#*
\bplannot#*
\theannotsymb#S
\GetAnnotSymbol{category}
\SetAnnotSymbols{comma list}
\DefineEPrintURL{eprint type}{URL}#U
#endif

### biblatex-realauthor v2.7.1a ###
#ifOption:bibstyle=realauthor
#include:xpatch
\mkbibrealauthor{arg}#*
\mkrealauthor{arg}#*
\realauthorequalsign#*
\mkbibrealeditor{arg}#*
\mkrealeditor{arg}#*
\realeditorequalsign#*
#endif

### biblatex-sbl v2.0 ###
#ifOption:style=sbl
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from biblatex-sbl.def (loaded by sbl.bbx)
citepages=#omit,separate
nonlatinbooktitle#true,false
nonlatinmaintitle#true,false
nonlatintitle#true,false
partsinvols#true,false
shorthandformat=#italic,roman
usetitle#true,false
usexref#true,false
#endkeyvals
# from biblatex-sbl.def (loaded by sbl.bbx)
#include:xpatch
\begrelateddelimmultivolarticle#S
\locationpublisherdelim#S
\multiseriesdelim#S
\oftitlepunct#S
\postnominaldelim#S
\publisherdelim#S
\relateddelimmultivolarticle#S
\reprintdelim#S
\reprintpunct#S
\sblabbrevwidth#S
\seriesnumberdelim#S
\titleaddonpunct#S
\titlevolumedelim#S
\totitlepunct#S
\translatedtitlepunct#S
# from sbl.cbx
#include:biblatex-source-division
\abbrev{bibid}#C
\Afullcite[postnote%text]{bibid}#C
\afullcite[postnote%text]{bibid}#C
\Afullcite[prenote%text][postnote%text]{bibid}#C
\afullcite[prenote%text][postnote%text]{bibid}#C
\afullcites(post%text){bibid}{bibid}#*C
\Afullcites(post%text){bibid}{bibid}#*C
\afullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Afullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\afullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Afullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\afullcites(pre%text)(post%text){bibid}{bibid}#C
\Afullcites(pre%text)(post%text){bibid}{bibid}#C
\Afullcites[post%text]{bibid}[post%text]{bibid}#*C
\afullcites[post%text]{bibid}[post%text]{bibid}#*C
\afullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Afullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Afullcites{bibid}{bibid}#C
\afullcites{bibid}{bibid}#C
\Afullcite{bibid}#C
\afullcite{bibid}#C
\atranscite[postnote%text]{bibid}#C
\Atranscite[postnote%text]{bibid}#C
\atranscite[prenote%text][postnote%text]{bibid}#C
\Atranscite[prenote%text][postnote%text]{bibid}#C
\Atranscites(post%text){bibid}{bibid}#*C
\atranscites(post%text){bibid}{bibid}#*C
\atranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Atranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\atranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Atranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\atranscites(pre%text)(post%text){bibid}{bibid}#C
\Atranscites(pre%text)(post%text){bibid}{bibid}#C
\Atranscites[post%text]{bibid}[post%text]{bibid}#*C
\atranscites[post%text]{bibid}[post%text]{bibid}#*C
\atranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Atranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\atranscites{bibid}{bibid}#C
\Atranscites{bibid}{bibid}#C
\atranscite{bibid}#C
\Atranscite{bibid}#C
\atransfullcite[postnote%text]{bibid}#C
\Atransfullcite[postnote%text]{bibid}#C
\Atransfullcite[prenote%text][postnote%text]{bibid}#C
\atransfullcite[prenote%text][postnote%text]{bibid}#C
\Atransfullcites(post%text){bibid}{bibid}#*C
\atransfullcites(post%text){bibid}{bibid}#*C
\atransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Atransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Atransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\atransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Atransfullcites(pre%text)(post%text){bibid}{bibid}#C
\atransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Atransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\atransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\atransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Atransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Atransfullcites{bibid}{bibid}#C
\atransfullcites{bibid}{bibid}#C
\atransfullcite{bibid}#C
\Atransfullcite{bibid}#C
\avolfullcite[postnote%text]{bibid}#C
\Avolfullcite[postnote%text]{bibid}#C
\avolfullcite[prenote%text][postnote%text]{bibid}#C
\Avolfullcite[prenote%text][postnote%text]{bibid}#C
\avolfullcites(post%text){bibid}{bibid}#*C
\Avolfullcites(post%text){bibid}{bibid}#*C
\Avolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\avolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Avolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\avolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Avolfullcites(pre%text)(post%text){bibid}{bibid}#C
\avolfullcites(pre%text)(post%text){bibid}{bibid}#C
\Avolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\avolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Avolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\avolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\avolfullcites{bibid}{bibid}#C
\Avolfullcites{bibid}{bibid}#C
\avolfullcite{bibid}#C
\Avolfullcite{bibid}#C
\Avoltranscite[postnote%text]{bibid}#C
\avoltranscite[postnote%text]{bibid}#C
\Avoltranscite[prenote%text][postnote%text]{bibid}#C
\avoltranscite[prenote%text][postnote%text]{bibid}#C
\Avoltranscites(post%text){bibid}{bibid}#*C
\avoltranscites(post%text){bibid}{bibid}#*C
\Avoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\avoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Avoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\avoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Avoltranscites(pre%text)(post%text){bibid}{bibid}#C
\avoltranscites(pre%text)(post%text){bibid}{bibid}#C
\avoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Avoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\avoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Avoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Avoltranscites{bibid}{bibid}#C
\avoltranscites{bibid}{bibid}#C
\Avoltranscite{bibid}#C
\avoltranscite{bibid}#C
\Avoltransfullcite[postnote%text]{bibid}#C
\avoltransfullcite[postnote%text]{bibid}#C
\Avoltransfullcite[prenote%text][postnote%text]{bibid}#C
\avoltransfullcite[prenote%text][postnote%text]{bibid}#C
\Avoltransfullcites(post%text){bibid}{bibid}#*C
\avoltransfullcites(post%text){bibid}{bibid}#*C
\avoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Avoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Avoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\avoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Avoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\avoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\avoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Avoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\avoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Avoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Avoltransfullcites{bibid}{bibid}#C
\avoltransfullcites{bibid}{bibid}#C
\Avoltransfullcite{bibid}#C
\avoltransfullcite{bibid}#C
\bibentrycite{bibid}#*C
\biblistcite{bibid}#*C
\citecollection[postnote%text]{bibid}#C
\citecollection[prenote%text][postnote%text]{bibid}#C
\citecollection{bibid}#C
\Citefullauthor*[postnote%text]{bibid}#C
\citefullauthor*[postnote%text]{bibid}#C
\Citefullauthor*[prenote%text][postnote%text]{bibid}#C
\citefullauthor*[prenote%text][postnote%text]{bibid}#C
\citefullauthor*{bibid}#C
\Citefullauthor*{bibid}#C
\citefullauthor[postnote%text]{bibid}#C
\Citefullauthor[postnote%text]{bibid}#C
\citefullauthor[prenote%text][postnote%text]{bibid}#C
\Citefullauthor[prenote%text][postnote%text]{bibid}#C
\Citefullauthor{bibid}#C
\citefullauthor{bibid}#C
\citejournal{bibid}#C
\citeseries{bibid}#C
\citeshortauthor*[postnote%text]{bibid}#C
\Citeshortauthor*[postnote%text]{bibid}#C
\citeshortauthor*[prenote%text][postnote%text]{bibid}#C
\Citeshortauthor*[prenote%text][postnote%text]{bibid}#C
\citeshortauthor*{bibid}#C
\Citeshortauthor*{bibid}#C
\citeshortauthor[postnote%text]{bibid}#C
\Citeshortauthor[postnote%text]{bibid}#C
\citeshortauthor[prenote%text][postnote%text]{bibid}#C
\Citeshortauthor[prenote%text][postnote%text]{bibid}#C
\citeshortauthor{bibid}#C
\Citeshortauthor{bibid}#C
\citeshorthand{bibid}#C
\DeclareNestableCiteCommand*{csname}{def}#S
\DeclareNestableCiteCommand{csname}{def}#S
\ffullcite[postnote%text]{bibid}#C
\Ffullcite[postnote%text]{bibid}#C
\ffullcite[prenote%text][postnote%text]{bibid}#C
\Ffullcite[prenote%text][postnote%text]{bibid}#C
\ffullcites(post%text){bibid}{bibid}#*C
\Ffullcites(post%text){bibid}{bibid}#*C
\ffullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ffullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ffullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ffullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ffullcites(pre%text)(post%text){bibid}{bibid}#C
\Ffullcites(pre%text)(post%text){bibid}{bibid}#C
\Ffullcites[post%text]{bibid}[post%text]{bibid}#*C
\ffullcites[post%text]{bibid}[post%text]{bibid}#*C
\Ffullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ffullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ffullcites{bibid}{bibid}#C
\ffullcites{bibid}{bibid}#C
\ffullcite{bibid}#C
\Ffullcite{bibid}#C
\ftfullcite[postnote%text]{bibid}#C
\Ftfullcite[postnote%text]{bibid}#C
\Ftfullcite[prenote%text][postnote%text]{bibid}#C
\ftfullcite[prenote%text][postnote%text]{bibid}#C
\Ftfullcites(post%text){bibid}{bibid}#*C
\Ftfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Ftfullcites(pre%text)(post%text){bibid}{bibid}#C
\Ftfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Ftfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftfullcites{bibid}{bibid}#C
\ftfullcite{bibid}#C
\Ftfullcite{bibid}#C
\ftranscite[postnote%text]{bibid}#C
\Ftranscite[postnote%text]{bibid}#C
\Ftranscite[prenote%text][postnote%text]{bibid}#C
\ftranscite[prenote%text][postnote%text]{bibid}#C
\ftranscites(post%text){bibid}{bibid}#*C
\Ftranscites(post%text){bibid}{bibid}#*C
\ftranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ftranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ftranscites(pre%text)(post%text){bibid}{bibid}#C
\Ftranscites(pre%text)(post%text){bibid}{bibid}#C
\Ftranscites[post%text]{bibid}[post%text]{bibid}#*C
\ftranscites[post%text]{bibid}[post%text]{bibid}#*C
\Ftranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ftranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftranscites{bibid}{bibid}#C
\ftranscites{bibid}{bibid}#C
\Ftranscite{bibid}#C
\ftranscite{bibid}#C
\Ftransfullcite[postnote%text]{bibid}#C
\ftransfullcite[postnote%text]{bibid}#C
\ftransfullcite[prenote%text][postnote%text]{bibid}#C
\Ftransfullcite[prenote%text][postnote%text]{bibid}#C
\ftransfullcites(post%text){bibid}{bibid}#*C
\Ftransfullcites(post%text){bibid}{bibid}#*C
\Ftransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\ftransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\ftransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Ftransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Ftransfullcites(pre%text)(post%text){bibid}{bibid}#C
\ftransfullcites(pre%text)(post%text){bibid}{bibid}#C
\ftransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Ftransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\ftransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ftransfullcites{bibid}{bibid}#C
\Ftransfullcites{bibid}{bibid}#C
\Ftransfullcite{bibid}#C
\ftransfullcite{bibid}#C
\fttranscite[postnote%text]{bibid}#C
\Fttranscite[postnote%text]{bibid}#C
\Fttranscite[prenote%text][postnote%text]{bibid}#C
\fttranscite[prenote%text][postnote%text]{bibid}#C
\Fttranscites(post%text){bibid}{bibid}#*C
\Fttranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Fttranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Fttranscites(pre%text)(post%text){bibid}{bibid}#C
\Fttranscites[post%text]{bibid}[post%text]{bibid}#*C
\Fttranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fttranscites{bibid}{bibid}#C
\Fttranscite{bibid}#C
\fttranscite{bibid}#C
\Fttransfullcite[postnote%text]{bibid}#C
\fttransfullcite[postnote%text]{bibid}#C
\Fttransfullcite[prenote%text][postnote%text]{bibid}#C
\fttransfullcite[prenote%text][postnote%text]{bibid}#C
\Fttransfullcites(post%text){bibid}{bibid}#*C
\Fttransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Fttransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Fttransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Fttransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Fttransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fttransfullcites{bibid}{bibid}#C
\fttransfullcite{bibid}#C
\Fttransfullcite{bibid}#C
\ftvolfullcite[postnote%text]{bibid}#C
\Ftvolfullcite[postnote%text]{bibid}#C
\ftvolfullcite[prenote%text][postnote%text]{bibid}#C
\Ftvolfullcite[prenote%text][postnote%text]{bibid}#C
\Ftvolfullcites(post%text){bibid}{bibid}#*C
\ftvolfullcites(post%text){bibid}{bibid}#*C
\ftvolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftvolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftvolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ftvolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ftvolfullcites(pre%text)(post%text){bibid}{bibid}#C
\Ftvolfullcites(pre%text)(post%text){bibid}{bibid}#C
\Ftvolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\ftvolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\ftvolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftvolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ftvolfullcites{bibid}{bibid}#C
\Ftvolfullcites{bibid}{bibid}#C
\Ftvolfullcite{bibid}#C
\ftvolfullcite{bibid}#C
\ftvoltranscite[postnote%text]{bibid}#C
\Ftvoltranscite[postnote%text]{bibid}#C
\ftvoltranscite[prenote%text][postnote%text]{bibid}#C
\Ftvoltranscite[prenote%text][postnote%text]{bibid}#C
\Ftvoltranscites(post%text){bibid}{bibid}#*C
\ftvoltranscites(post%text){bibid}{bibid}#*C
\ftvoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftvoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ftvoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ftvoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ftvoltranscites(pre%text)(post%text){bibid}{bibid}#C
\Ftvoltranscites(pre%text)(post%text){bibid}{bibid}#C
\ftvoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Ftvoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\ftvoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftvoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftvoltranscites{bibid}{bibid}#C
\ftvoltranscites{bibid}{bibid}#C
\Ftvoltranscite{bibid}#C
\ftvoltranscite{bibid}#C
\Ftvoltransfullcite[postnote%text]{bibid}#C
\ftvoltransfullcite[postnote%text]{bibid}#C
\Ftvoltransfullcite[prenote%text][postnote%text]{bibid}#C
\ftvoltransfullcite[prenote%text][postnote%text]{bibid}#C
\Ftvoltransfullcites(post%text){bibid}{bibid}#*C
\ftvoltransfullcites(post%text){bibid}{bibid}#*C
\Ftvoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\ftvoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\ftvoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Ftvoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Ftvoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\ftvoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Ftvoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\ftvoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\ftvoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ftvoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ftvoltransfullcites{bibid}{bibid}#C
\Ftvoltransfullcites{bibid}{bibid}#C
\ftvoltransfullcite{bibid}#C
\Ftvoltransfullcite{bibid}#C
\Fullcite[postnote%text]{bibid}#C
\Fullcite[prenote%text][postnote%text]{bibid}#C
\fullcitecmd#S
\fullcites(post%text){bibid}{bibid}#*C
\Fullcites(post%text){bibid}{bibid}#*C
\fullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Fullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\fullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Fullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\fullcites(pre%text)(post%text){bibid}{bibid}#C
\Fullcites(pre%text)(post%text){bibid}{bibid}#C
\Fullcites[post%text]{bibid}[post%text]{bibid}#*C
\fullcites[post%text]{bibid}[post%text]{bibid}#*C
\Fullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\fullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fullcites{bibid}{bibid}#C
\fullcites{bibid}{bibid}#C
\Fullcite{bibid}#C
\Fvolfullcite[postnote%text]{bibid}#C
\fvolfullcite[postnote%text]{bibid}#C
\Fvolfullcite[prenote%text][postnote%text]{bibid}#C
\fvolfullcite[prenote%text][postnote%text]{bibid}#C
\Fvolfullcites(post%text){bibid}{bibid}#*C
\fvolfullcites(post%text){bibid}{bibid}#*C
\Fvolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\fvolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Fvolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\fvolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Fvolfullcites(pre%text)(post%text){bibid}{bibid}#C
\fvolfullcites(pre%text)(post%text){bibid}{bibid}#C
\Fvolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\fvolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\fvolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fvolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fvolfullcites{bibid}{bibid}#C
\fvolfullcites{bibid}{bibid}#C
\fvolfullcite{bibid}#C
\Fvolfullcite{bibid}#C
\Fvoltranscite[postnote%text]{bibid}#C
\fvoltranscite[postnote%text]{bibid}#C
\Fvoltranscite[prenote%text][postnote%text]{bibid}#C
\fvoltranscite[prenote%text][postnote%text]{bibid}#C
\Fvoltranscites(post%text){bibid}{bibid}#*C
\fvoltranscites(post%text){bibid}{bibid}#*C
\Fvoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\fvoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\fvoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Fvoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Fvoltranscites(pre%text)(post%text){bibid}{bibid}#C
\fvoltranscites(pre%text)(post%text){bibid}{bibid}#C
\Fvoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\fvoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\fvoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fvoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fvoltranscites{bibid}{bibid}#C
\fvoltranscites{bibid}{bibid}#C
\Fvoltranscite{bibid}#C
\fvoltranscite{bibid}#C
\Fvoltransfullcite[postnote%text]{bibid}#C
\fvoltransfullcite[postnote%text]{bibid}#C
\fvoltransfullcite[prenote%text][postnote%text]{bibid}#C
\Fvoltransfullcite[prenote%text][postnote%text]{bibid}#C
\fvoltransfullcites(post%text){bibid}{bibid}#*C
\Fvoltransfullcites(post%text){bibid}{bibid}#*C
\fvoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Fvoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Fvoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\fvoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\fvoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Fvoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\fvoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Fvoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Fvoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\fvoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Fvoltransfullcites{bibid}{bibid}#C
\fvoltransfullcites{bibid}{bibid}#C
\Fvoltransfullcite{bibid}#C
\fvoltransfullcite{bibid}#C
\ifinparens{arg1}{arg2}#S
\mksblsmartfootcite{arg}#S
\parencitecollection[postnote%text]{bibid}#C
\parencitecollection[prenote%text][postnote%text]{bibid}#C
\parencitecollection{bibid}#C
\pfullcite[postnote%text]{bibid}#C
\Pfullcite[postnote%text]{bibid}#C
\Pfullcite[prenote%text][postnote%text]{bibid}#C
\pfullcite[prenote%text][postnote%text]{bibid}#C
\Pfullcite[prenote%text][postnote%text]{bibid}#C
\Pfullcite[prenote%text][postnote%text]{bibid}#C
\pfullcites(post%text){bibid}{bibid}#*C
\Pfullcites(post%text){bibid}{bibid}#*C
\Pfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\pfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Pfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\pfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\pfullcites(pre%text)(post%text){bibid}{bibid}#C
\Pfullcites(pre%text)(post%text){bibid}{bibid}#C
\Pfullcites[post%text]{bibid}[post%text]{bibid}#*C
\pfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Pfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Pfullcites{bibid}{bibid}#C
\pfullcites{bibid}{bibid}#C
\pfullcite{bibid}#C
\Pfullcite{bibid}#C
\ptranscite[postnote%text]{bibid}#C
\Ptranscite[postnote%text]{bibid}#C
\ptranscite[prenote%text][postnote%text]{bibid}#C
\ptranscites(post%text){bibid}{bibid}#*C
\Ptranscites(post%text){bibid}{bibid}#*C
\ptranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ptranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ptranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ptranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ptranscites(pre%text)(post%text){bibid}{bibid}#C
\Ptranscites(pre%text)(post%text){bibid}{bibid}#C
\Ptranscites[post%text]{bibid}[post%text]{bibid}#*C
\ptranscites[post%text]{bibid}[post%text]{bibid}#*C
\ptranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Ptranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ptranscites{bibid}{bibid}#C
\Ptranscites{bibid}{bibid}#C
\ptranscite{bibid}#C
\Ptranscite{bibid}#C
\Ptransfullcite[postnote%text]{bibid}#C
\ptransfullcite[postnote%text]{bibid}#C
\ptransfullcite[prenote%text][postnote%text]{bibid}#C
\Ptransfullcites(post%text){bibid}{bibid}#*C
\ptransfullcites(post%text){bibid}{bibid}#*C
\Ptransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\ptransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Ptransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\ptransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Ptransfullcites(pre%text)(post%text){bibid}{bibid}#C
\ptransfullcites(pre%text)(post%text){bibid}{bibid}#C
\ptransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Ptransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Ptransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ptransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\ptransfullcites{bibid}{bibid}#C
\Ptransfullcites{bibid}{bibid}#C
\ptransfullcite{bibid}#C
\Ptransfullcite{bibid}#C
\pvolfullcite[postnote%text]{bibid}#C
\Pvolfullcite[postnote%text]{bibid}#C
\pvolfullcite[prenote%text][postnote%text]{bibid}#C
\Pvolfullcite[prenote%text][postnote%text]{bibid}#C
\Pvolfullcites(post%text){bibid}{bibid}#*C
\pvolfullcites(post%text){bibid}{bibid}#*C
\Pvolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\pvolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\pvolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Pvolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Pvolfullcites(pre%text)(post%text){bibid}{bibid}#C
\pvolfullcites(pre%text)(post%text){bibid}{bibid}#C
\Pvolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\pvolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\pvolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Pvolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pvolfullcites{bibid}{bibid}#C
\Pvolfullcites{bibid}{bibid}#C
\pvolfullcite{bibid}#C
\Pvolfullcite{bibid}#C
\Pvoltranscite[postnote%text]{bibid}#C
\pvoltranscite[postnote%text]{bibid}#C
\pvoltranscite[prenote%text][postnote%text]{bibid}#C
\Pvoltranscite[prenote%text][postnote%text]{bibid}#C
\Pvoltranscites(post%text){bibid}{bibid}#*C
\pvoltranscites(post%text){bibid}{bibid}#*C
\pvoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\pvoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Pvoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\pvoltranscites(pre%text)(post%text){bibid}{bibid}#C
\Pvoltranscites(pre%text)(post%text){bibid}{bibid}#C
\pvoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pvoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pvoltranscites{bibid}{bibid}#C
\Pvoltranscites{bibid}{bibid}#C
\Pvoltranscite{bibid}#C
\pvoltranscite{bibid}#C
\pvoltransfullcite[postnote%text]{bibid}#C
\Pvoltransfullcite[postnote%text]{bibid}#C
\Pvoltransfullcite[prenote%text][postnote%text]{bibid}#C
\pvoltransfullcite[prenote%text][postnote%text]{bibid}#C
\pvoltransfullcites(post%text){bibid}{bibid}#*C
\Pvoltransfullcites(post%text){bibid}{bibid}#*C
\pvoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\pvoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\pvoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Pvoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\pvoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Pvoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pvoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pvoltransfullcites{bibid}{bibid}#C
\Pvoltransfullcites{bibid}{bibid}#C
\Pvoltransfullcite{bibid}#C
\pvoltransfullcite{bibid}#C
\sblfootquotepunct[punctuation]{entry key}
\sblfootquotepunct{entry key}
\sfullcite[postnote%text]{bibid}#C
\Sfullcite[postnote%text]{bibid}#C
\sfullcite[prenote%text][postnote%text]{bibid}#C
\Sfullcite[prenote%text][postnote%text]{bibid}#C
\Sfullcites(post%text){bibid}{bibid}#*C
\sfullcites(post%text){bibid}{bibid}#*C
\Sfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\sfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Sfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\sfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Sfullcites(pre%text)(post%text){bibid}{bibid}#C
\sfullcites(pre%text)(post%text){bibid}{bibid}#C
\sfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Sfullcites[post%text]{bibid}[post%text]{bibid}#*C
\sfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Sfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\sfullcites{bibid}{bibid}#C
\Sfullcites{bibid}{bibid}#C
\sfullcite{bibid}#C
\Sfullcite{bibid}#C
\stranscite[postnote%text]{bibid}#C
\Stranscite[postnote%text]{bibid}#C
\Stranscite[prenote%text][postnote%text]{bibid}#C
\stranscite[prenote%text][postnote%text]{bibid}#C
\Stranscites(post%text){bibid}{bibid}#*C
\stranscites(post%text){bibid}{bibid}#*C
\Stranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\stranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\stranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Stranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\stranscites(pre%text)(post%text){bibid}{bibid}#C
\Stranscites(pre%text)(post%text){bibid}{bibid}#C
\Stranscites[post%text]{bibid}[post%text]{bibid}#*C
\stranscites[post%text]{bibid}[post%text]{bibid}#*C
\stranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Stranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Stranscites{bibid}{bibid}#C
\stranscites{bibid}{bibid}#C
\stranscite{bibid}#C
\Stranscite{bibid}#C
\stransfullcite[postnote%text]{bibid}#C
\Stransfullcite[postnote%text]{bibid}#C
\stransfullcite[prenote%text][postnote%text]{bibid}#C
\Stransfullcite[prenote%text][postnote%text]{bibid}#C
\stransfullcites(post%text){bibid}{bibid}#*C
\Stransfullcites(post%text){bibid}{bibid}#*C
\stransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Stransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\stransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Stransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\stransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Stransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Stransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\stransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\stransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Stransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Stransfullcites{bibid}{bibid}#C
\stransfullcites{bibid}{bibid}#C
\stransfullcite{bibid}#C
\Stransfullcite{bibid}#C
\svolfullcite[postnote%text]{bibid}#C
\Svolfullcite[postnote%text]{bibid}#C
\Svolfullcite[prenote%text][postnote%text]{bibid}#C
\svolfullcite[prenote%text][postnote%text]{bibid}#C
\svolfullcites(post%text){bibid}{bibid}#*C
\Svolfullcites(post%text){bibid}{bibid}#*C
\Svolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\svolfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\svolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Svolfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\svolfullcites(pre%text)(post%text){bibid}{bibid}#C
\Svolfullcites(pre%text)(post%text){bibid}{bibid}#C
\svolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Svolfullcites[post%text]{bibid}[post%text]{bibid}#*C
\svolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Svolfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\svolfullcites{bibid}{bibid}#C
\Svolfullcites{bibid}{bibid}#C
\Svolfullcite{bibid}#C
\svolfullcite{bibid}#C
\svoltranscite[postnote%text]{bibid}#C
\Svoltranscite[postnote%text]{bibid}#C
\Svoltranscite[prenote%text][postnote%text]{bibid}#C
\svoltranscite[prenote%text][postnote%text]{bibid}#C
\Svoltranscites(post%text){bibid}{bibid}#*C
\svoltranscites(post%text){bibid}{bibid}#*C
\svoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Svoltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Svoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\svoltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\svoltranscites(pre%text)(post%text){bibid}{bibid}#C
\Svoltranscites(pre%text)(post%text){bibid}{bibid}#C
\svoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Svoltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Svoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\svoltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\svoltranscites{bibid}{bibid}#C
\Svoltranscites{bibid}{bibid}#C
\svoltranscite{bibid}#C
\Svoltranscite{bibid}#C
\svoltransfullcite[postnote%text]{bibid}#C
\Svoltransfullcite[postnote%text]{bibid}#C
\Svoltransfullcite[prenote%text][postnote%text]{bibid}#C
\svoltransfullcite[prenote%text][postnote%text]{bibid}#C
\Svoltransfullcites(post%text){bibid}{bibid}#*C
\svoltransfullcites(post%text){bibid}{bibid}#*C
\Svoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\svoltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Svoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\svoltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\svoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Svoltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Svoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\svoltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Svoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\svoltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Svoltransfullcites{bibid}{bibid}#C
\svoltransfullcites{bibid}{bibid}#C
\Svoltransfullcite{bibid}#C
\svoltransfullcite{bibid}#C
\Transcite[postnote%text]{bibid}#C
\Transcite[prenote%text][postnote%text]{bibid}#C
\transcitecmd#S
\transcites(post%text){bibid}{bibid}#*C
\Transcites(post%text){bibid}{bibid}#*C
\Transcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\transcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Transcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\transcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Transcites(pre%text)(post%text){bibid}{bibid}#C
\transcites(pre%text)(post%text){bibid}{bibid}#C
\transcites[post%text]{bibid}[post%text]{bibid}#*C
\Transcites[post%text]{bibid}[post%text]{bibid}#*C
\transcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Transcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\transcites{bibid}{bibid}#C
\Transcites{bibid}{bibid}#C
\Transcite{bibid}#C
\Transfullcite[postnote%text]{bibid}#C
\Transfullcite[prenote%text][postnote%text]{bibid}#C
\transfullcites(post%text){bibid}{bibid}#*C
\Transfullcites(post%text){bibid}{bibid}#*C
\transfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Transfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Transfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\transfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\transfullcites(pre%text)(post%text){bibid}{bibid}#C
\Transfullcites(pre%text)(post%text){bibid}{bibid}#C
\Transfullcites[post%text]{bibid}[post%text]{bibid}#*C
\transfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Transfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\transfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Transfullcites{bibid}{bibid}#C
\transfullcites{bibid}{bibid}#C
\Transfullcite{bibid}#C
\Volfullcite[postnote%text]{bibid}#C
\volfullcite[postnote%text]{bibid}#C
\volfullcite[prenote%text][postnote%text]{bibid}#C
\Volfullcite[prenote%text][postnote%text]{bibid}#C
\volfullcites(post%text){bibid}{bibid}#*C
\Volfullcites(post%text){bibid}{bibid}#*C
\volfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Volfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\volfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\Volfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\volfullcites(pre%text)(post%text){bibid}{bibid}#C
\Volfullcites(pre%text)(post%text){bibid}{bibid}#C
\volfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Volfullcites[post%text]{bibid}[post%text]{bibid}#*C
\volfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Volfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Volfullcites{bibid}{bibid}#C
\volfullcites{bibid}{bibid}#C
\volfullcite{bibid}#C
\Volfullcite{bibid}#C
\voltranscite[postnote%text]{bibid}#C
\Voltranscite[postnote%text]{bibid}#C
\Voltranscite[prenote%text][postnote%text]{bibid}#C
\voltranscite[prenote%text][postnote%text]{bibid}#C
\voltranscites(post%text){bibid}{bibid}#*C
\Voltranscites(post%text){bibid}{bibid}#*C
\voltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Voltranscites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Voltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\voltranscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\voltranscites(pre%text)(post%text){bibid}{bibid}#C
\Voltranscites(pre%text)(post%text){bibid}{bibid}#C
\voltranscites[post%text]{bibid}[post%text]{bibid}#*C
\Voltranscites[post%text]{bibid}[post%text]{bibid}#*C
\voltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Voltranscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Voltranscites{bibid}{bibid}#C
\voltranscites{bibid}{bibid}#C
\voltranscite{bibid}#C
\Voltranscite{bibid}#C
\Voltransfullcite[postnote%text]{bibid}#C
\voltransfullcite[postnote%text]{bibid}#C
\Voltransfullcite[prenote%text][postnote%text]{bibid}#C
\voltransfullcite[prenote%text][postnote%text]{bibid}#C
\voltransfullcites(post%text){bibid}{bibid}#*C
\Voltransfullcites(post%text){bibid}{bibid}#*C
\voltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Voltransfullcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\Voltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\voltransfullcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\voltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\Voltransfullcites(pre%text)(post%text){bibid}{bibid}#C
\voltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\Voltransfullcites[post%text]{bibid}[post%text]{bibid}#*C
\voltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Voltransfullcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Voltransfullcites{bibid}{bibid}#C
\voltransfullcites{bibid}{bibid}#C
\Voltransfullcite{bibid}#C
\voltransfullcite{bibid}#C
#endif

### biblatex-science v1.2 ###
#ifOption:style=science
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articletitle#true,false
#endkeyvals
#endif

### biblatex-socialscienceshuberlin v0.0.1 ###
#ifOption:style=socialscienceshuberlin
# from socialscienceshuberlin.bbx
#include:xcolor
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
colornames#true,false
#endkeyvals
\socialscienceshuberlinversion#S
\socialscienceshuberlindate#S
sshuberlincolor#B
# loads ext-authoryear.bbx and ext-authoryear.cbx
\mkoutercitedelims{arg}#*
\mkinnercitedelims{arg}#*
\mkouterparencitedelims{arg}#*
\mkinnerparencitedelims{arg}#*
\mkoutertextcitedelims{arg}#*
\mkinnertextcitedelims{arg}#*
\mkouterfootcitedelims{arg}#*
\mkinnerfootcitedelims{arg}#*
\mkoutersupercitedelims{arg}#*
\namenumberdelim#*
\nonamenumberdelim#*
\innametitledelim#*
\extradateonlycompcitedelim#*
\extradateonlycompciterangedelim#*
\extranameonlycompcitedelim#*
\extranameonlycompciterangedelim#*
# from ext-dashed-common.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
dashed=#true,false,fullhash,bibnamehash
#endkeyvals
# from ext-biblatex-aux.def
\DeclareOuterCiteDelims{cite cmd}{open delim}{close delim}
\DeclareInnerCiteDelims{cite cmd}{open delim}{close delim}
\UndeclareOuterCiteDelims{cite cmd}
\UndeclareInnerCiteDelims{cite cmd}
\UndeclareCiteDelims{cite cmd}
\DeclareOuterCiteDelimsAlias{cite alias}{cite cmd}
\DeclareOuterCiteDelimsAlias*{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias{cite alias}{cite cmd}
\DeclareInnerCiteDelimsAlias*{cite alias}{cite cmd}
\RegisterCiteDelims{modifier}{cite cmd}
\mkextblxsupercite{text}#*
\mkextblxfootcite{text}#*
\mkextblxfootcitetext{text}#*
\mksmartcite{text}#*
# from ext-standard.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
articlein#true,false
citexref#true,false
innamebeforetitle#true,false
innameidem#true,false
maintitleaftertitle#true,false
introcite=#false,plain,label
#endkeyvals
\mkibid{arg}#*
\introcitepunct#*
\introcitebreak#*
\introcitewidth#*
\introcitesep#*
\AtIntrocite{code}
\AtIntrocite*{code}
\AtXrefcite{code}
\AtXrefcite*{code}
\titleaddonpunct#*
\titlemaintitledelim#*
\maintitletitledelim#*
\voltitledelim#*
\jourvoldelim#*
\jourserdelim#*
\servoldelim#*
\volnumdatedelim#*
\volnumdelim#*
\sernumdelim#*
\locdatedelim#*
\locpubdelim#*
\publocdelim#*
\pubdatedelim#*
#endif

### biblatex-software v1.2-8 ###
#ifOption:bibstyle=software
# from software.bbx
#include:xurl
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
halid#true,false
swhid#true,false
shortswhid#true,false
swlabels#true,false
vcs#true,false
license#true,false
addendum#true,false
crossrefexpansion=#verbose,conditional
#endkeyvals
#endif

### biblatex-spbasic v0.04 ###
#ifOption:style=biblatex-spbasic
# from biblatex-spbasic.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
pubstate#true,false
#endkeyvals
#endif

### thuthesis v1.0 ###
#ifOption:style=thuthesis-author-year
# loads gb7714-2015ay.bbx and gb7714-2015ay.cbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015ay.bbx
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-2015ay.cbx
gblabelref#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-2015ay.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealnoathor#*
\dealsortlan#*
\bibitemindent#*
\therefnumeric#*
\biblabelextend#*
\setaligngbnumeric#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
# from gb7714-2015ay.cbx
\mkbibleftborder#*
\mkbibrightborder#*
\compextradelim#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citets{bibid}{bibid}#*C
\citets(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text){bibid}{bibid}#*C
\citets(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citets[post%text]{bibid}[post%text]{bibid}#*C
\citets[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citets(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=thuthesis-bachelor
# loads gb7714-2015.bbx and gb7714-2015.cbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015.bbx
citexref#true,false
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-2015.cbx
gblabelref#true,false
gbcitecomp#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-2015.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
# from gb7714-2015.cbx
\mkbibleftborder#*
\mkbibrightborder#*
\mkbibsuperbracket{text}#*
\mkbibsuperscriptusp{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

#ifOption:style=thuthesis-numeric
# loads gb7714-2015.bbx and gb7714-2015.cbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
# from gb7714-2015.bbx
citexref#true,false
gbmedium#true,false
gbannote#true,false
gbfieldtype#true,false
gbfnperpage#true,false
gbfootbib#true,false
gbstyle#true,false
gbtype#true,false
gbcodegbk#true,false
gbstrict#true,false
gbtitlelink#true,false
gbctexset#true,false
gbnoauthor#true,false
gbfieldstd#true,false
gbpub#true,false
gbpunctin#true,false
gblanorder=#chineseahead,englishahead,%<string%>
gbcitelocal=#gb7714-2015,chinese,english
gbbiblocal=#gb7714-2015,chinese,english
gblocal=#gb7714-2015,chinese,english
gbbiblabel=#bracket,parens,plain,dot,box,circle
gbnamefmt=#uppercase,lowercase,givenahead,familyahead,pinyin,quanpin,reverseorder
gbalign=#right,left,center,gb7714-2015,gb7714-2015ay
# from gb7714-2015.cbx
gblabelref#true,false
gbcitecomp#true,false
gbcitelabel=#bracket,parens,plain,dot,box,circle
#endkeyvals
# from gb7714-2015.bbx
#include:xstring
\versionofgbtstyle#S
\versionofbiblatex#S
\defversion{arg1}{arg2}{arg3}#S
\switchversion{arg1}{arg2}#S
\testCJKfirst{field}#*
\multivolparser{arg}#*
\multinumberparser{arg}#*
\footbibmargin#*
\footbiblabelsep#*
\execgbfootbib#*
\thegbnamefmtcase#*
\mkgbnumlabel{arg}#*
\thegbalignlabel#*
\thegbcitelocalcase#*
\thegbbiblocalcase#*
\lancnorder#S
\lanjporder#S
\lankrorder#S
\lanenorder#S
\lanfrorder#S
\lanruorder#S
\execlanodeah#*
\thelanordernum#*
\execlanodudf{string}#*
\setlocalbibstring{string}{text}
\setlocalbiblstring{string}{text}
\dealsortlan#*
\bibitemindent#*
\biblabelextend#*
\setaligngbstyle#*
\lengthid#*
\lengthlw#*
\itemcmd#*
\setaligngbstyleay#*
\publocpunct#*
\bibtitlefont#*
\bibauthorfont#*
\bibpubfont#*
\execgbfdfmtstd#*
\aftertransdelim#*
\gbcaselocalset#*
\gbpinyinlocalset#*
\gbquanpinlocalset#*
\defdoublelangentry{entrykey1}{entrykey2}
\addEntryField{entrykeys}{field}{fieldvalue}
\entrykeya#S
\entrykeyb#S
\userfieldabcde#S
\pubdatadelim#*
# from gb7714-2015.cbx
\mkbibleftborder#*
\mkbibrightborder#*
\mkbibsuperbracket{text}#*
\mkbibsuperscriptusp{text}#*
\upcite{bibid}#*C
\upcite[postnote%text]{bibid}#*C
\upcite[prenote%text][postnote%text]{bibid}#*C
\pagescite{bibid}#C
\pagescite[postnote%text]{bibid}#C
\pagescite[prenote%text][postnote%text]{bibid}#C
\yearpagescite{bibid}#C
\yearpagescite[postnote%text]{bibid}#C
\yearpagescite[prenote%text][postnote%text]{bibid}#C
\yearcite{bibid}#C
\yearcite[postnote%text]{bibid}#C
\yearcite[prenote%text][postnote%text]{bibid}#C
\authornumcite{bibid}#C
\authornumcite[postnote%text]{bibid}#C
\authornumcite[prenote%text][postnote%text]{bibid}#C
\citet{bibid}#*C
\citet[postnote%text]{bibid}#*C
\citet[prenote%text][postnote%text]{bibid}#*C
\citep{bibid}#*C
\citep[postnote%text]{bibid}#*C
\citep[prenote%text][postnote%text]{bibid}#*C
\citetns{bibid}#*C
\citetns[postnote%text]{bibid}#*C
\citetns[prenote%text][postnote%text]{bibid}#*C
\citepns{bibid}#*C
\citepns[postnote%text]{bibid}#*C
\citepns[prenote%text][postnote%text]{bibid}#*C
\inlinecite{bibid}#*C
\inlinecite[postnote%text]{bibid}#*C
\inlinecite[prenote%text][postnote%text]{bibid}#*C
\citec{bibid}#C
\citec[postnote%text]{bibid}#C
\citec[prenote%text][postnote%text]{bibid}#C
\citecs{bibid}{bibid}#C
\citecs(post%text){bibid}{bibid}#*C
\citecs(pre%text)(post%text){bibid}{bibid}#C
\citecs(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\citecs[post%text]{bibid}[post%text]{bibid}#*C
\citecs[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citecs(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\authornumcites{bibid}{bibid}#C
\authornumcites(post%text){bibid}{bibid}#*C
\authornumcites(pre%text)(post%text){bibid}{bibid}#C
\authornumcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[post%text]{bibid}[post%text]{bibid}#*C
\authornumcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\authornumcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
#endif

### biblatex-trad v0.5 ###
#ifOption:style=trad-abbrv
# from trad-abbrv.bbx
# loads trad-standard.bbx
\volumenumberdelim#*
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
#endif

#ifOption:style=trad-alpha
# from trad-alpha.bbx
# loads trad-standard.bbx
\volumenumberdelim#*
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
#endif

#ifOption:style=trad-plain
# from trad-plain.bbx
# loads trad-standard.bbx
\volumenumberdelim#*
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
#endif

#ifOption:style=trad-standard
# from trad-standard.bbx
\volumenumberdelim#*
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
#endif

#ifOption:style=trad-unsrt
# from trad-unsrt.bbx
# loads trad-standard.bbx
\volumenumberdelim#*
\newcommaunit#*
\newcommaunit*#*
\newcommaunitStar#S
\newcommaunitNoStar#S
#endif

### biblatex-unified v1.20 ###
#ifOption:style=unified
# from unified.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueandeditor#true,false
compactlinks#true,false
alllinks#true,false
#endkeyvals
\mkbibdateunified{arg1}{arg2}{arg3}#*
# from unified.cbx
#include:xpatch
\iflinkparens{true}{false}#*
# deprecated
\pgcitep{bibid}{text}#SC
\pgcitealt{bibid}{text}#SC
\pgcitet{bibid}{text}#SC
\pgposscitet{bibid}{text}#SC
\seccitealt{bibid}{text}#SC
\seccitep{bibid}{text}#SC
\seccitet{bibid}{text}#SC
\secposscitet{bibid}{text}#SC
\posscitet{bibid}#SC
\posscitet[postnote%text]{bibid}#SC
\posscitet[prenote%text][postnote%text]{bibid}#SC
\posscitealt{bibid}#SC
\posscitealt[postnote%text]{bibid}#SC
\posscitealt[prenote%text][postnote%text]{bibid}#SC
\possciteauthor{bibid}#SC
\possciteauthor[postnote%text]{bibid}#SC
\possciteauthor[prenote%text][postnote%text]{bibid}#SC
#endif

### univie-ling v2.9 ###
#ifOption:style=univie-ling
# from univie-ling.bbx
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueeditor#true,false
annotations#true,false
#endkeyvals
\annotsep#*
\annotationdelim#*
\mkbibdateunified{arg1}{arg2}{arg3}#*
#endif

### windycity 2023-05-03 ###
#ifOption:style=windycity
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
annotate#true,false
collsonly#true,false
ibid#true,false
issn#true,false
library#true,false
noetal#true,false
nolos#true,false
nopages#true,false
reflist#true,false
sentencecase#true,false
short#true,false
shortafter#true,false
shortfirst#true,false
shortlinks#true,false
swapvol#true,false
#endkeyvals
\idemcite{bibid}#C
\idemcite[postnote%text]{bibid}#C
\idemcite[prenote%text][postnote%text]{bibid}#C
\idemcites{bibid}{bibid}#C
\idemcites(post%text){bibid}{bibid}#*C
\idemcites(pre%text)(post%text){bibid}{bibid}#C
\idemcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\idemcites[post%text]{bibid}[post%text]{bibid}#*C
\idemcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\idemcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\footidemcite{bibid}#C
\footidemcite[postnote%text]{bibid}#C
\footidemcite[prenote%text][postnote%text]{bibid}#C
\footidemcites{bibid}{bibid}#C
\footidemcites(post%text){bibid}{bibid}#*C
\footidemcites(pre%text)(post%text){bibid}{bibid}#C
\footidemcites(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\footidemcites[post%text]{bibid}[post%text]{bibid}#*C
\footidemcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\footidemcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\parenauth{bibid}#C
\parenauth[postnote%text]{bibid}#C
\parenauth[prenote%text][postnote%text]{bibid}#C
\parenauths{bibid}{bibid}#C
\parenauths(post%text){bibid}{bibid}#*C
\parenauths(pre%text)(post%text){bibid}{bibid}#C
\parenauths(pre%text)(post%text)[post%text]{bibid}[post%text]{bibid}#*C
\parenauths[post%text]{bibid}[post%text]{bibid}#*C
\parenauths[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\parenauths(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C
\mkmonthrange{arg1}{arg2}#*
\mkmonthdayrange{arg1}{arg2}#*
\mkmonthdayyearrange{arg1}{arg2}#*
\anona#*
\anonb#*
\crossreflist#*
\pluga#*
\plugb#*
\xtitle#*
\xeditor#*
\yeditor#*
\edtypes#*
\transtypes#*
\AtBeginLists#*
\AtEveryItem#*
\authtypes#*
\iffieldstart{field}{sym}{true}{false}#*
#endif
