# numodel package
# Matthew Bertucci 2026/11/30 for v0.15.0

#include:amsmath
#include:amssymb
#include:xfrac
#include:tikz
#include:tikzlibraryshapes.symbols
#include:luacode
#include:siunitx
#include:float
#include:tabularray
#include:numodel-plot

\begin{modelinstruction}
\begin{modelinstruction}[options%keyvals]
\end{modelinstruction}

\computemodel
\computemodel[options%keyvals]
\copymodel[options%keyvals]{source}{copy}
\copymodel{source}{copy}
\diagrammodel[options%keyvals]{xvar}{yvar}[extra]{label%plain}
\diagrammodel[options%keyvals]{xvar}{yvar}{label%plain}
\diagrammodel{xvar}{yvar}[extra]{label%plain}
\diagrammodel{xvar}{yvar}{label%plain}
\exportmodel{name}
\exportmodel[options%keyvals]{name}
\graphicmodel
\graphicmodel[options%keyvals]
\mcoordsp{prefix}{xvar}{yvar}
\mcoords{xvar}{yvar}
\modelinstructiontext
\modelinstructiontext[options%keyvals]
\mprovideunit{unit%cmd}{symbol}
\mremoverule[prefix]{name}
\mremoverule{name}
\mrule*[options%keyvals]{LHS}{expr}
\mrule*{LHS}{expr}
\mrule[options%keyvals]{LHS}{expr}
\mruletext[options%keyvals]{text}
\mruletext{text}
\mrule{LHS}{expr}
\mstepatp{prefix}{name}{var}{value}
\mstepat{name}{var}{value}
\mstepp{prefix}{name}{i}
\mstep{name}{i}
\mstop[options%keyvals]{expr}
\mstop{expr}
\mvar[options%keyvals]{name}{text}{start}{unit}{sig}{type}
\mvar{name}{text}{start}{unit}{sig}{type}
\newmodelprefix{name}
\newmodelprefix[options%keyvals]{name}
\NumodelForEachVar{code}
\numodelsetup{options%keyvals}
\switchmodelprefix{name}
\tablemodel[options%keyvals]{name1,name2,...}
\tablemodel{name1,name2,...}
\textmodel
\textmodel[options%keyvals]

# not documented
\numodelexportwarn{arg1}{arg2}#S
\numodelexportwritten{arg}#S
\numodelmaxiterwarning#S
\NumodelNumInput{arg}#S
\NumodelQtyInput{arg1}{arg2}#S
\NumodelStartNum{arg1}{arg2}{arg3}{arg4}{arg5}#S
\NumodelStartPre{arg1}{arg2}{arg3}{arg4}#S
\NumodelStartQty{arg1}{arg2}{arg3}{arg4}{arg5}{arg6}#S