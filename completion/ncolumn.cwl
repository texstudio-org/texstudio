# ncolumn package
# Matthew Bertucci 2026/11/29 for v0.3

\ncolumnsetup{options%keyvals}

#keyvals:\usepackage/ncolumn#c,\ncolumnsetup
columns=%<integer%>
footnotes=#column,last-column,span
footnote-columns=%<integer%>
footnote-reserve=##L
same-page-spans#true,false
#endkeyvals

\ncolumn{integer}
\ncolumn{integer}[content%text]

\spanblock{content%text}
\spanblock[options%keyvals]{content%text}

#keyvals:\spanblock
span=%<integer%>
at=#tl,tr,bl,br,t,b
#endkeyvals
