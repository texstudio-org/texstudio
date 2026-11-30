# toptesi-scudo package
# Matthew Bertucci 4/21/2022 for v6.4.06

#include:amsmath
#include:amssymb
#include:amsthm
#include:lscape
#include:setspace
#include:calc
#include:ifthen
#include:caption
#include:subcaption
#include:tabularx
#include:booktabs
#include:multirow
#include:siunitx
#include:float
#include:nomencl
#include:csquotes
#include:biblatex
# loads natbib option of biblatex
#include:imakeidx
#include:indentfirst

#keyvals:\documentclass/toptesi#c
mybibliostyle
#endkeyvals

\begin{ThesisTitlePage}
\end{ThesisTitlePage}

\CClicence{text}
\CycleNumber{number}
\diff#m
\Disclaimer{text}
\eu
\ExaminationDate{date}
\ExaminerList{list of examiners}
\fivestars#*
\gei
\ifmybibstyle#*
\iu
\ju
\keywords{keywords%text}
\mybibstylefalse#*
\mybibstyletrue#*
\Ndissertation{dissertation name%text}
\Ndoctoralprogram{doctoral program%text}
\Nexaminationcommittee{heading%text}
\Nlocation{location}
\NSupervisor{singular%text}{plural%text}
\PhDschoolLogo[height]{imagefile}#g
\PhDschoolLogo{imagefile}#g
\printloghi#*
\printnomencl#*
\printnomencl[space]#*
\ProgramName{name%text}
\setlogodistance{distance%l}
\Signature{signature}
\subject{subject%text}
\subtitle{text}
\SupervisorList{list of supervisors}
\SupervisorNumber{number}

# from natbib option of biblatex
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