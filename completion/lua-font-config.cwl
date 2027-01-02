# lua-font-config package
# Matthew Bertucci 2026/12/22 for v0.4

#include:svn-prov
#include:lua-unicode-math

\autofontconfig{locale}{keyvals}
\autofontconfig{locale}[base id]{keyvals}
\fontconfig{keyvals}
\fontconfig[font set id]{keyvals}

#keyvals:\autofontconfig,\fontconfig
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
