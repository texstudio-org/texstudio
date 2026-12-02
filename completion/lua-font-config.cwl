# lua-font-config package
# Matthew Bertucci 2026/11/29 for v0.3.1

#include:svn-prov
#include:lua-unicode-math

\fontconfig{keyvals}
\fontconfig[font set id]{keyvals}

#keyvals:\fontconfig
rm=%<family name%>
rm={%<keyvals%>}
sf=%<family name%>
sf={%<keyvals%>}
tt=%<family name%>
tt={%<keyvals%>}
family=%<family name%>
family={%<keyvals%>}
math=%<family name%>
math={%<keyvals%>}
debug={%<keyvals%>}
#endkeyvals

\newfontset{id}
\newfontset[base id]{id}
\usefontset{id}
\normalmath
