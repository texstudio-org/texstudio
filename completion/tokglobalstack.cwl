# tokglobalstack package
# Matthew Bertucci 2026/12/03 for v1.0

\globalstack_csnew:n {%<⟨stack prefix⟩%>}#/%expl3
\globalstack_new:N %<⟨stack var⟩%>#/%expl3
\globalstack_gpush:Nn %<⟨stack var⟩%> {%<⟨tokens⟩%>}#/%expl3
\globalstack_gput_right:Nn %<⟨stack var⟩%> {%<⟨tokens⟩%>}#/%expl3
\globalstack_gput_left:Nn %<⟨stack var⟩%> {%<⟨tokens⟩%>}#/%expl3
\globalstack_gpop:N %<⟨stack var⟩%>#/%expl3
