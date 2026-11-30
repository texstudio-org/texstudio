# string-diagrams package
# Matthew Bertucci 2026/11/29 for v0.5.0

#include:tikz
#include:tikzlibraryfit
#include:tikzlibraryquotes

#keyvals:\node#c
box
box math
box ports north=%<integer%>
box ports east=%<integer%>
box ports south=%<integer%>
box ports west=%<integer%>
box ports=%<integer1%>/%<integer2%>/%<integer3%>/%<integer4%>
dot
boundary
#endkeyvals

\wires{wires}
\wires[TikZ keys]{wires}

#keyvals:\begin{tikzpicture},\tikz,\tikzset,\begin{scope},\scoped
wire flow=#north,south,east,west
every box/.style={%<TikZ keys%>}
every boundary/.style={%<TikZ keys%>}
#endkeyvals
