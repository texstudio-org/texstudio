# altsubsup package
# Matthew Bertucci 2026/11/29 for v2.0

#include:amstext

\altsubsupset{keyvals}

#keyvals:\usepackage/altsubsup#c
mode=#lua,active-symbols,active-delimiters,nolua
nolua
#endkeyvals

#keyvals:\usepackage/altsubsup#c,\altsubsupset#c
only-subscripts
subscript
only-superscripts
superscript
subscripts-and-superscripts
both
disable
spbmark
#endkeyvals

#ifOption:spbmark
#include:spbmark
#endif

#keyvals:\altsubsupset#c
command=%<command%>
subscript-command=%<command%>
superscript-command=%<command%>
put-left=%<code%>
subscript-put-left=%<code%>
superscript-put-left=%<code%>
no-catcode-warnings#true,false
patch-macro=%<list of macros%>
enable
new-delimiters={%<delimiters={settings},...%>}
define-letter-command={%<command=delim,...%>}
%<delimiters%>/command=%<command%>
%<delimiters%>/put-left=%<code%>
%<delimiters%>/enable
%<delimiters%>/disable
spbmark-subscript-style=%<style%>
spbmark-superscript-style=%<style%>
spbmark-style=%<style%>
#endkeyvals

\SetAltSubscriptCommand{command}
\SetAltSubscriptCommand*{code}
\SetAltSuperscriptCommand{command}
\SetAltSuperscriptCommand*{code}
\SetAltSubSupCommands{command}
\SetAltSubSupCommands*{code}

\leftbracket#m
