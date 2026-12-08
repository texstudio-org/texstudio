# codeverbatim package
# Matthew Bertucci 2026/12/01 for v1.0

\cvHideSpc{text}
\cvNewEnvironment[keyvals]{envname}{xargs}{begdef}{enddef}#N
\cvNewEnvironment{envname}{xargs}{begdef}{enddef}#N
\cvNewStoreCommands[keyvals]{cs-base}
\cvNewStoreCommands{cs-base}
\cvRetokenEnvNewCommand[keyvals]{env-cmd}{envname}
\cvRetokenEnvNewCommand{env-cmd}{envname}
\cvRetokenNewCommandV{cmd}#d
\cvRetokenNewCommand{cmd}#d
\cvSetEnvCC{keyvals}
\cvSVerbNew[keyvals]{start-pattern}{end-pattern}{code}
\cvSVerbNew{start-pattern}{end-pattern}{code}
\cvSVerbOff
\cvSVerbOn
\cvSVerbSet[keyvals]{code}
\cvSVerbSet{code}
\cvSVerbUndefAll
\cvSVerbUndef{start-pattern}
\cvSVerb{verbatimSymbol}#S
\cvSVerb|%<code%>|
