# luatufte class
# Matthew Bertucci 2026/12/11 for v0.1.0

#include:blindtext
#include:caption
#include:class-scrbook
#include:framed
#include:hvfloat
#include:idxlayout
#include:luacode
#include:marginnote
#include:microtype
#include:perpage
#include:placeins
#include:ragged2e
#include:scrlayer-scrpage
#include:unicode-math
#include:xcolor

\LTsetup{options%keyvals}

#keyvals:\documentclass/luatufte#c,\LTsetup
inner-margin=##L
outer-margin=##L
top-margin=##L
bottom-margin=##L
margin-width=##L
margin-gap=##L
measure
A5
B5
wide-caption-order=#source,alignment
color-model=#rgb,cmyk
monochrome#true,false
margin-check=#off,warn,error
sidenote-numbering=#chapter,continuous
note-numbering=#chapter,continuous
margin-side=#outer,right
wide-captions=#margin,full
marginnote-syntax=#native,tufte
chapter-style=#compact,wide
sections=#numbered,unnumbered
float-captions=#standard,outer
note-placement=#foot,margin
body-align=#justified,raggedright
marginals=#auto,justified,raggedleft,raggedright,raggedouter
tufte
sfsidenotes
nofonts
fonts
nols
ls
nohyper
hyper
toc=
notoc
justified
symmetric
nobib
notitlepage
bidi
nobidi
debug
sidenote=#auto,justified,raggedleft,raggedright,raggedouter
marginnote=#auto,justified,raggedleft,raggedright,raggedouter
citation=#auto,justified,raggedleft,raggedright,raggedouter
caption=#auto,justified,raggedleft,raggedright,raggedouter
#endkeyvals

#ifOption:hyper
#include:hyperref
#endif

\begin{LTfloatcaptions}{standard|outer}
\end{LTfloatcaptions}
\begin{LTfullwidth}
\end{LTfullwidth}
\begin{LTfullwidthpages}
\end{LTfullwidthpages}
\begin{LTmarginfigure}
\begin{LTmarginfigure}[offset]
\end{LTmarginfigure}
\begin{LTmargintable}
\begin{LTmargintable}[offset]
\end{LTmargintable}
\begin{LTsidecaptionfigure}{caption%text}{label}#l
\begin{LTsidecaptionfigure}[pos]{caption%text}{label}#l
\begin{LTsidecaptionfigure}
\end{LTsidecaptionfigure}
\begin{LTwideblock}
\end{LTwideblock}

\author[short names]{names}
\LTallcapsspacing{text}
\LTallcaps{text}
\LTblindtext
\LTbreak
\LTcolophon[option]{fields}
\LTcolophonname#*
\LTcolophon{fields}
\LTdatevalue
\LTforcerectofloat
\LTforceversofloat
\LTgitcommit{commit}
\LTloadhyperref
\LTmaketitlepage
\LTmargintoc
\LTmargintoc[offset]
\LTmargintoc[offset][depth]
\LTmorefloats
\LTnewlinetospace{text}
\LTnewthought{text}
\LTpagefootnote[offset]{text}
\LTpagefootnote{text}
\LTplainauthor
\LTplainpublisher
\LTplaintitle
\LTprintsettings
\LTpublisher[short names]{names}
\LTpublisher{names}
\LTrecalculate
\LTrunningtitle{text}
\LTsetcaptionfont{font commands}
\LTsetcaptionoffset{length}
\LTsetcitationfont{font commands}
\LTsetfloatalignment{pos}
\LTsetmarginnotefont{font commands}
\LTsetsidenotefont{font commands}
\LTsidenote*[mark][offset]{text}
\LTsidenote*[mark]{text}
\LTsidenote*{text}
\LTsidenote[mark][offset]{text}
\LTsidenote[mark]{text}
\LTsidenoteautorefname#*
\LTsidenotemark
\LTsidenotemark[mark]
\LTsidenotetext[mark][offset]{text}
\LTsidenotetext[mark]{text}
\LTsidenotetext{text}
\LTsidenote{text}
\LTskip
\LTskipamount#L
\LTsmallcapsspacing{text}
\LTsmallcaps{text}
\LTthanklessauthor
\LTthanklesspublisher
\LTthanklesstitle
\publishers{names}
\thesidenote#*
\title[short title%text]{text}
