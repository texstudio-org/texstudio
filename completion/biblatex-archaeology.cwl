# biblatex-archaeology package
# Matthew Bertucci 2022/05/01 for v2.2

#include:xpatch
#include:xstring
#include:array
#include:calc
#include:tabulary

#keyvals:\usepackage/biblatex#c,\ExecuteBibliographyOptions#c
capitalizeprefixinbiblist#true,false
citeshortin#true,false
editionsuperscript=#none,predate,postdate,prelabel,postlabel,preloc,postloc,posttitle
giveninitligatures={%<lig1,lig2,...%>}
idemincitation#true,false
injournal#true,false
journallocation#true,false
maxbooknames=%<integer%>
minbooknames=%<integer%>
minrealdatediff=%<integer%>
maxreviewnames=%<integer%>
minreviewnames=%<integer%>
noseries#true,false
nothesistitlepunct#true,false
notitlepunct#true,false
origfields#true,false
pagesfirst#true,false
positionlabeldate=#both,label,location
preservelastauthor#true,false
repeatlabel=#dashed,false,true
reviewedauthoraftertitle#true,false
seriesorlocation#true,false
shortform=#false,title,true
shortjournal#true,false
shortseries#true,false
subseries#true,false
summarytitle#true,false
tabbedlabeldate#true,false
titlebrackets#true,false
titlenote#true,false
useeventdate#true,false
useeventnumber#true,false
usefestschriftaddon#true,false
useinstitution=#aspublisher,false,locationfirst,omitlocation,omitlocationifurl,pluslocation
uselocation=#false,omitifseries,true
usemultivenue#true,false
usepublisher#true,false
usesourceeditor#true,false
useunpublishedthesis#true,false
volumeafterseries#true,false
#endkeyvals

\citeissue{bibid}#C
\citeissue[postnote%text]{bibid}#C
\citeissue[prenote%text][postnote%text]{bibid}#C

\fciteissue{bibid}#C
\fciteissue[postnote%text]{bibid}#C
\fciteissue[prenote%text][postnote%text]{bibid}#C

\pciteissue{bibid}#C
\pciteissue[postnote%text]{bibid}#C
\pciteissue[prenote%text][postnote%text]{bibid}#C

\citeissues{bibid}{bibid}#C
\citeissues(pre%text){bibid}{bibid}#*C
\citeissues(pre%text)(post%text){bibid}{bibid}#C
\citeissues(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\citeissues[pre%text]{bibid}[pre%text]{bibid}#*C
\citeissues[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\citeissues(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\fciteissues{bibid}{bibid}#C
\fciteissues(pre%text){bibid}{bibid}#*C
\fciteissues(pre%text)(post%text){bibid}{bibid}#C
\fciteissues(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\fciteissues[pre%text]{bibid}[pre%text]{bibid}#*C
\fciteissues[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\fciteissues(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\pciteissues{bibid}{bibid}#C
\pciteissues(pre%text){bibid}{bibid}#*C
\pciteissues(pre%text)(post%text){bibid}{bibid}#C
\pciteissues(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\pciteissues[pre%text]{bibid}[pre%text]{bibid}#*C
\pciteissues[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\pciteissues(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\posscite{bibid}#C
\posscite[postnote%text]{bibid}#C
\posscite[prenote%text][postnote%text]{bibid}#C

\Posscite{bibid}#C
\Posscite[postnote%text]{bibid}#C
\Posscite[prenote%text][postnote%text]{bibid}#C

\posscites{bibid}{bibid}#C
\posscites(pre%text){bibid}{bibid}#*C
\posscites(pre%text)(post%text){bibid}{bibid}#C
\posscites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\posscites[pre%text]{bibid}[pre%text]{bibid}#*C
\posscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\posscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Posscites{bibid}{bibid}#C
\Posscites(pre%text){bibid}{bibid}#*C
\Posscites(pre%text)(post%text){bibid}{bibid}#C
\Posscites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\Posscites[pre%text]{bibid}[pre%text]{bibid}#*C
\Posscites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Posscites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\shortformcite{bibid}#C
\shortformcite[postnote%text]{bibid}#C
\shortformcite[prenote%text][postnote%text]{bibid}#C

\shortformcites{bibid}{bibid}#C
\shortformcites(pre%text){bibid}{bibid}#*C
\shortformcites(pre%text)(post%text){bibid}{bibid}#C
\shortformcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\shortformcites[pre%text]{bibid}[pre%text]{bibid}#*C
\shortformcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\shortformcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\sfcite{bibid}#C
\sfcite[postnote%text]{bibid}#C
\sfcite[prenote%text][postnote%text]{bibid}#C

\sfcites{bibid}{bibid}#C
\sfcites(pre%text){bibid}{bibid}#*C
\sfcites(pre%text)(post%text){bibid}{bibid}#C
\sfcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\sfcites[pre%text]{bibid}[pre%text]{bibid}#*C
\sfcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\sfcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\reviewcite{bibid}#C
\reviewcite[postnote%text]{bibid}#C
\reviewcite[prenote%text][postnote%text]{bibid}#C

\previewcite{bibid}#C
\previewcite[postnote%text]{bibid}#C
\previewcite[prenote%text][postnote%text]{bibid}#C

\textreviewcite{bibid}#C
\textreviewcite[postnote%text]{bibid}#C
\textreviewcite[prenote%text][postnote%text]{bibid}#C

\Reviewcite{bibid}#C
\Reviewcite[postnote%text]{bibid}#C
\Reviewcite[prenote%text][postnote%text]{bibid}#C

\Previewcite{bibid}#C
\Previewcite[postnote%text]{bibid}#C
\Previewcite[prenote%text][postnote%text]{bibid}#C

\Textreviewcite{bibid}#C
\Textreviewcite[postnote%text]{bibid}#C
\Textreviewcite[prenote%text][postnote%text]{bibid}#C

\reviewcites{bibid}{bibid}#C
\reviewcites(pre%text){bibid}{bibid}#*C
\reviewcites(pre%text)(post%text){bibid}{bibid}#C
\reviewcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\reviewcites[pre%text]{bibid}[pre%text]{bibid}#*C
\reviewcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\reviewcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\previewcites{bibid}{bibid}#C
\previewcites(pre%text){bibid}{bibid}#*C
\previewcites(pre%text)(post%text){bibid}{bibid}#C
\previewcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\previewcites[pre%text]{bibid}[pre%text]{bibid}#*C
\previewcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\previewcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\textreviewcites{bibid}{bibid}#C
\textreviewcites(pre%text){bibid}{bibid}#*C
\textreviewcites(pre%text)(post%text){bibid}{bibid}#C
\textreviewcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\textreviewcites[pre%text]{bibid}[pre%text]{bibid}#*C
\textreviewcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\textreviewcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Reviewcites{bibid}{bibid}#C
\Reviewcites(pre%text){bibid}{bibid}#*C
\Reviewcites(pre%text)(post%text){bibid}{bibid}#C
\Reviewcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\Reviewcites[pre%text]{bibid}[pre%text]{bibid}#*C
\Reviewcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Reviewcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Previewcites{bibid}{bibid}#C
\Previewcites(pre%text){bibid}{bibid}#*C
\Previewcites(pre%text)(post%text){bibid}{bibid}#C
\Previewcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\Previewcites[pre%text]{bibid}[pre%text]{bibid}#*C
\Previewcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Previewcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\Textreviewcites{bibid}{bibid}#C
\Textreviewcites(pre%text){bibid}{bibid}#*C
\Textreviewcites(pre%text)(post%text){bibid}{bibid}#C
\Textreviewcites(pre%text)(post%text)[pre%text]{bibid}[pre%text]{bibid}#*C
\Textreviewcites[pre%text]{bibid}[pre%text]{bibid}#*C
\Textreviewcites[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#*C
\Textreviewcites(pre%text)(post%text)[pre%text][post%text]{bibid}[pre%text][post%text]{bibid}#C

\DefineGenitiveApostropheChars{language}{csv}
\DeclareGenitiveApostropheChars{csv}
\SuppressAdditiveLbxSuffixes{csv}

\labelnamedatewidth#*
\ifselfcontained{true}{false}#*
\mkbibletterspacing{text}#*
\textls{text}#*
\mkbibrepeatgiven{text}#*
\mkbibrepeatfamily{text}#*
\mkbibrepeatprefix{text}#*
\mkbibrepeatsuffix{text}#*
\mkbibbooknamegiven{text}#*
\mkbibbooknamefamily{text}#*
\mkbibbooknameprefix{text}#*
\mkbibbooknamesuffix{text}#*
\mkbibsourcenamegiven{text}#*
\mkbibsourcenamefamily{text}#*
\mkbibsourcenameprefix{text}#*
\mkbibsourcenamesuffix{text}#*
\mkbiblistnamegiven{text}#*
\mkbiblistnamefamily{text}#*
\mkbiblistnameprefix{text}#*
\mkbiblistnamesuffix{text}#*
\mkbibreviewnamefamily{text}#*
\mkbibreviewnamegiven{text}#*
\mkbibreviewnameprefix{text}#*
\mkbibreviewnamesuffix{text}#*
\ifshortform{name}{true}{false}#*
\nameshortformdelim#*
\ifrepeatlabel{string}{true}{false}#*
\repeatlabeldash#*
\repeatlabeldelim#*
\mkbibfestschriftnamegiven{text}#*
\mkbibfestschriftnamefamily{text}#*
\mkbibfestschriftnameprefix{text}#*
\mkbibfestschriftnamesuffix{text}#*
\multivenuedelim#*
\eventtypepunct#*
\titleseriesdelim#*
\articletitlepunct#*
\inbookbookdelim#*
\ifnothesistitlepunct{true}{false}#*
\articlesubtitlepunct#*
\ifsourceeditor{true}{false}#*
\multisourceeditordelim#*
\finalsourceeditordelim#*
\booklabelnamepunct#*
\volumedatedelim#*
\journalvolumedelim#*
\volumenumberdelim#*
\multireviewdelim#*
\finalreviewdelim#*
\multireviewnamedelim#*
\finalreviewnamedelim#*
\reviewofnamedelim#*
\ifeditionsuperscript{name}{true}{false}#*
\mkbiblocationaddon{text}#*
\finallistdelim#*
\ifuselocation{name}{true}{false}#*
\ifpagesfirst{true}{false}#*
\locationpublisherdelim#*
\iforigfields{true}{false}#*
\ifuseinstitution{name}{true}{false}#*
\institutionlocationdelim#*
\typeinstitutiondelim#*
\ifpositionlabeldate{name}{true}{false}#*
\ifnewspaper{true}{false}#*
\ifbibextrayear{true}{false}#*
\daterealdatedelim#*
\bibdatesubseqesep#*
\bibdaterangesepx{arg}#*
\ifidemincitation{true}{false}#*
\seenotedelim#*
\mkbibandothers{text}#*
\finalnameellipsis#*
\posscitealias#*
\strongcitedelim#*
\ifseenote{true}{false}#*
\iftabbedlabeldate{true}{false}#*
\begin{tabbedlabeldate}#*
\end{tabbedlabeldate}#*
\tabbedlabeldatewidth#*
\seriespunct#*
\noseriespunct#*
\seriesnumberdelim#*
\subnumberseriesdelim#*
\printgiveninitligatureslist#*
\NewValue#S