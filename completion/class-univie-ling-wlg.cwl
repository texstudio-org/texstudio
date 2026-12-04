# univie-ling-wlg class
# Matthew Bertucci 2026/12/03 for v.2.10

#include:array
#include:booktabs
#include:caption
#include:cochineal
#include:covington
#include:csquotes
#include:DejaVuSansMono
#include:doclicense
#include:enumitem
#include:etoc
#include:fancyhdr
#include:footmisc
#include:graphicx
#include:hyperref
#include:isodate
#include:microtype
#include:multirow
#include:pdfpages
#include:prettyref
#include:ragged2e
#include:refcount
#include:scalefnt
#include:sourcesans
#include:textcase
#include:totpages
#include:translator
#include:url
#include:varioref
#include:xcolor

#keyvals:\documentclass/univie-ling-wlg#c
biblatex#true,false
covington#true,false
draftmark=#true,false,firstpage
expertfonts#true,false
peerrev#true,false
preprint#true,false
titlepage=#none,specialprint,issue
type=#paper,review
#endkeyvals

#ifOption:biblatex
#include:biblatex
# loads style=univie-ling option of biblatex
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueeditor#true,false
#endkeyvals
\mkbibdateunified{arg1}{arg2}{arg3}#*
#endif
#ifOption:biblatex=true
#include:biblatex
# loads style=univie-ling option of biblatex
#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
issueeditor#true,false
#endkeyvals
\mkbibdateunified{arg1}{arg2}{arg3}#*
#endif

#ifOption:expertfonts
#include:MinionPro
#include:MyriadPro
#endif
#ifOption:expertfonts=true
#include:MinionPro
#include:MyriadPro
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

\aff*[m|f]{affiliation%text}
\aff*{affiliation%text}
\aff[m|f]{affiliation%text}
\aff{affiliation%text}
\author[short names]{names}
\backmatter
\Concept{text}
\edboardAL{name}
\edboardGL{name}
\edboardHL{name}
\Expression{text}
\frontmatter
\includefinalpaper[options%keyvals]{file}
\includefinalpaper{file}
\issue{number}{year}
\issueeditors{names}
\issuesubtitle{text}
\issuetitle{text}
\jedboard{name}
\jeditors{name}
\keywords{word1,word2,...%text}
\mainmatter
\makeissuetitle
\Meaning{text}
\motto[source%text]{text}
\motto{text}
\startpage{number}
\techboard{name}
\title[short title%text]{text}
\versal{text}
\weblink{URL}#U
\weblink{URL}[date]#U
\SetURLDate{date}
\subtitle{text}
\urldate{date}

#keyvals:\includefinalpaper
author=%<name%>
title=%<text%>
subtitle=%<text%>
#endkeyvals

\AfterInputencOrAtEndPreamble{code}#S
\begin{wlgedboard}#S
\computelastpage#S
\condbreak{length}#S
\ebdlabel{arg}#S
\edblength#S
\end{wlgedboard}#S
\fnlabelwidth#S
\footnumwidth#S
\impressum#S
\lastpageref#S
\ljobname#S
\maxfn#S
\mkauthors{arg1}{arg2}#S
\mottosourceformat{arg}#S
\olddots#S
\SemTag{tag}{content}#S
\startpageref#S
\thenumauthors#S
\thestartpage#S
\urlprefix#S
\wlgurl#S
