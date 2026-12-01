# lc-visualizer package
# Matthew Bertucci 2026/11/29 for v1.0.0

#include:tikz
#include:tikzlibrarytikzmark
#include:tikzlibraryfit
#include:tikzlibraryshapes.multipart
#include:xspace
#include:etoolbox
#include:amsmath
#include:xargs

#keyvals:\usepackage/lc-visualizer#c
default-rewrites
no-default-rewrites
#endkeyvals

\equiv
\iflcNormalFormReached#*
\LC[options%keyvals]{term}
\lcArg
\lcCanonicalForm{command}{term}#d
\lcComputeReduction[options%keyvals]{term}
\lcComputeReduction{term}
\lcCreateNewArgumentRewritingRule{command}{name}{body}#d
\lcCreateNewRewritingRule{command}{name}{body}#d
\lcDeBruijn[options%keyvals]{term}
\lcDeBruijnForm{command}{term}#d
\lcDeBruijn{term}
\lcForgetMemo
\lcIfAlphaEquivalent{term1}{term2}{true code}{false code}
\lcLastNormalForm
\lcLastReductionSequence
\lcLastShownSteps
\lcLastStepCount
\lcListOf{list}#*
\lcLoadModule{modules}
\lcMultiSymbol{kinds}
\lcNewStyle{name}{code}
\lcNormalForm[options%keyvals]{term}
\lcNormalForm{term}
\lcRawArgumentRule{command}
\lcRedexLine{term}
\lcReduce[options%keyvals]{term}
\lcReduceSetup{options%keyvals}
\lcReduce{term}
\lcSetBinderGap{length}
\lcSetRedexLine{code}
\lcSetStepMark{code}
\lcSetup{options%keyvals}
\lcStepMark
\lcSteps
\lcStepState{steps}{mark}
\lcStepSymbol{relation}{kind}{mark}
\lcVar{name}
\LC{term}
\reducemarks[anchor]{from}{to}
\reducemarks[anchor]{from}{to}[TikZ keys]
\reducemarks{from}{to}
\reducemarks{from}{to}[TikZ keys]
\RLC[options%keyvals]{term}
\RLC{term}
\Y

# rewriting rules
\add#*
\and#*
\append#*
\cons#*
\eq#*
\false#*
\fst#*
\head#*
\ifelse#*
\isZero#*
\length#*
\ListContains#*
\ListNull#*
\ListProd#*
\ListSum#*
\list{list}#*
\lor#*
\mult#*
\nil#*
\not#*
\num{n}#*
\pair#*
\pred#*
\snd#*
\sub#*
\succ#*
\tail#*
\Tcomb#*
\true#*
\Ycomb#*

\a#S
\b#S
\c#S
\d#S
\e#S
\f#S
\g#S
\h#S
\i#S
\j#S
\k#S
\l#S
\m#S
\n#S
\o#S
\p#S
\q#S
\r#S
\s#S
\t#S
\u#S
\v#S
\w#S
\x#S
\y#S
\z#S

# not documented
\iflcdrawlambdaranges#S
\iflcshadeSameVaiables#S
\iflcSingleLambdasForMultiple#S
\lcdrawlambdarangesfalse#S
\lcdrawlambdarangestrue#S
\lcNormalFormReachedfalse#S
\lcNormalFormReachedtrue#S
\lcshadeSameVaiablesfalse#S
\lcshadeSameVaiablestrue#S
\lcSingleLambdasForMultiplefalse#S
\lcSingleLambdasForMultipletrue#S
\mathequiv#S
