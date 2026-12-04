# lt3matrix package
# Matthew Bertucci 2026/12/03 for v0.2

# 2e interface
\TransformApply[suffix]{coordinates}
\TransformApply{coordinates}
\TransformInit
\TransformInit[dimen]
\TransformRefresh
\TransformRefresh[matrix]
\TransformRestore{name}
\TransformRotate[center]{angle in radians}
\TransformRotated[center]{angle in degrees}
\TransformRotatedX[center]{angle in degrees}
\TransformRotatedX{angle in degrees}
\TransformRotatedY[center]{angle in degrees}
\TransformRotatedY{angle in degrees}
\TransformRotatedZ[center]{angle in degrees}
\TransformRotatedZ{angle in degrees}
\TransformRotated{angle in degrees}
\TransformRotateX[center]{angle in radians}
\TransformRotateX{angle in radians}
\TransformRotateY[center]{angle in radians}
\TransformRotateY{angle in radians}
\TransformRotateZ[center]{angle in radians}
\TransformRotateZ{angle in radians}
\TransformRotate{angle in radians}
\TransformSave{name}
\TransformScale[center]{scale}
\TransformScale{scale}
\TransformShear[center]{a,b,...}
\TransformShear{a,b,...}
\TransformShift{dx,dy,dz}

# l3 interface
\c_empty_matrix#/%expl3
\c_identity_four_matrix#/%expl3
\c_identity_three_matrix#/%expl3
\c_identity_two_matrix#/%expl3
\g_tmpa_matrix#/%expl3
\g_tmpb_matrix#/%expl3
\matrix_const:cnnn {%<⟨matrix name⟩%>} {%<⟨rows⟩%>} {%<⟨columns⟩%>} {%<⟨comma list⟩%>}#/%expl3
\matrix_const:Nnnn %<⟨matrix⟩%> {%<⟨rows⟩%>} {%<⟨columns⟩%>} {%<⟨comma list⟩%>}#/%expl3
\matrix_gabs:N %<⟨matrix⟩%>#/%expl3
\matrix_gabs:NN %<⟨destination⟩%> %<⟨source⟩%>#/%expl3
\matrix_gadd:NN %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gadd:Nn %<⟨matrix⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gadd:NNN %<⟨destination⟩%> %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gadd:NNn %<⟨destination⟩%> %<⟨source⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gdiv:Nn %<⟨matrix⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gdiv:NNn %<⟨destination⟩%> %<⟨source⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gmul:NN %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gmul:Nn %<⟨matrix⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gmul:NNN %<⟨destination⟩%> %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gmul:NNn %<⟨destination⟩%> %<⟨source⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gnegate:N %<⟨matrix⟩%>#/%expl3
\matrix_gnegate:NN %<⟨destination⟩%> %<⟨source⟩%>#/%expl3
\matrix_gpower:Nn %<⟨matrix⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gpower:NNn %<⟨destination⟩%> %<⟨source⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_ground:Nn %<⟨matrix⟩%> {%<⟨digits⟩%>}#/%expl3
\matrix_ground:NNn %<⟨destination⟩%> %<⟨source⟩%> {%<⟨digits⟩%>}#/%expl3
\matrix_gset:ce {%<⟨matrix name⟩%>} {%<⟨comma list⟩%>}#/%expl3
\matrix_gset:cn {%<⟨matrix name⟩%>} {%<⟨comma list⟩%>}#/%expl3
\matrix_gset:Ne %<⟨matrix⟩%> {%<⟨comma list⟩%>}#/%expl3
\matrix_gset:Nn %<⟨matrix⟩%> {%<⟨comma list⟩%>}#/%expl3
\matrix_gset_eq:cN {%<⟨matrix name1⟩%>} %<⟨matrix2⟩%>#/%expl3
\matrix_gset_eq:Nc %<⟨matrix1⟩%> {%<⟨matrix name2⟩%>}#/%expl3
\matrix_gset_eq:NN %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gsign:N %<⟨matrix⟩%>#/%expl3
\matrix_gsign:NN %<⟨destination⟩%> %<⟨source⟩%>#/%expl3
\matrix_gsub:NN %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gsub:Nn %<⟨matrix⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gsub:NNN %<⟨destination⟩%> %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_gsub:NNn %<⟨destination⟩%> %<⟨source⟩%> {%<⟨scalar⟩%>}#/%expl3
\matrix_gzero:c {%<⟨matrix name⟩%>}#/%expl3
\matrix_gzero:N %<⟨matrix⟩%>#/%expl3
\matrix_if_empty:NF %<⟨matrix⟩%> {%<⟨false code⟩%>}#/%expl3
\matrix_if_empty:NT %<⟨matrix⟩%> {%<⟨true code⟩%>}#/%expl3
\matrix_if_empty:NTF %<⟨matrix⟩%> {%<⟨true code⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_if_empty_p:N %<⟨matrix⟩%>#/%expl3
\matrix_if_identity:NF %<⟨matrix⟩%> {%<⟨false code⟩%>}#/%expl3
\matrix_if_identity:NT %<⟨matrix⟩%> {%<⟨true code⟩%>}#/%expl3
\matrix_if_identity:NTF %<⟨matrix⟩%> {%<⟨true code⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_if_same_dim:NNF %<⟨matrix1⟩%> %<⟨matrix2⟩%> {%<⟨false code⟩%>}#/%expl3
\matrix_if_same_dim:NnnF %<⟨matrix⟩%> {%<⟨rows⟩%>} {%<⟨columns⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_if_same_dim:NnnT %<⟨matrix⟩%> {%<⟨rows⟩%>} {%<⟨columns⟩%>} {%<⟨true code⟩%>}#/%expl3
\matrix_if_same_dim:NnnTF %<⟨matrix⟩%> {%<⟨rows⟩%>} {%<⟨columns⟩%>} {%<⟨true code⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_if_same_dim:NNT %<⟨matrix1⟩%> %<⟨matrix2⟩%> {%<⟨true code⟩%>}#/%expl3
\matrix_if_same_dim:NNTF %<⟨matrix1⟩%> %<⟨matrix2⟩%> {%<⟨true code⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_if_same_dim_p:NN %<⟨matrix1⟩%> %<⟨matrix2⟩%>#/%expl3
\matrix_if_same_dim_p:Nnn %<⟨matrix⟩%> {%<⟨rows⟩%>} {%<⟨columns⟩%>}#/%expl3
\matrix_if_square:NF %<⟨matrix⟩%> {%<⟨false code⟩%>}#/%expl3
\matrix_if_square:NT %<⟨matrix⟩%> {%<⟨true code⟩%>}#/%expl3
\matrix_if_square:NTF %<⟨matrix⟩%> {%<⟨true code⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_if_square_p:N %<⟨matrix⟩%>#/%expl3
\matrix_if_zero:NF %<⟨matrix⟩%> {%<⟨false code⟩%>}#/%expl3
\matrix_if_zero:NT %<⟨matrix⟩%> {%<⟨true code⟩%>}#/%expl3
\matrix_if_zero:NTF %<⟨matrix⟩%> {%<⟨true code⟩%>} {%<⟨false code⟩%>}#/%expl3
\matrix_log:c {%<⟨matrix name⟩%>}#/%expl3
\matrix_log:N %<⟨matrix⟩%>#/%expl3
\matrix_map_break:#/%expl3
\matrix_map_break:n {%<⟨code⟩%>}#/%expl3
\matrix_map_function:NN %<⟨matrix⟩%> %<⟨function⟩%>#/%expl3
\matrix_map_inline:Nn %<⟨matrix⟩%> {%<⟨inline code⟩%>}#/%expl3
\matrix_new:cnn {%<⟨matrix name⟩%>} {%<⟨rows⟩%>} {%<⟨columns⟩%>}#/%expl3
\matrix_new:N %<⟨matrix⟩%>#/%expl3
\matrix_new:Nnn %<⟨matrix⟩%> {%<⟨rows⟩%>} {%<⟨columns⟩%>}#/%expl3
\matrix_use:c {%<⟨matrix name⟩%>}#/%expl3
\matrix_use:N %<⟨matrix⟩%>#/%expl3
\transform_apply:nn {%<⟨coordinates⟩%>} {%<⟨suffix⟩%>}#/%expl3
\transform_apply:nnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨suffix⟩%>}#/%expl3
\transform_apply:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨suffix⟩%>}#/%expl3
\transform_apply_inline:nnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨code⟩%>}#/%expl3
\transform_apply_inline:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨code⟩%>}#/%expl3
\transform_init:n {%<⟨dimen⟩%>}#/%expl3
\transform_refresh:#/%expl3
\transform_refresh:N %<⟨matrix⟩%>#/%expl3
\transform_restore:n {%<⟨name⟩%>}#/%expl3
\transform_rotate:n {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate:nnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate_x:n {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate_x:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate_y:n {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate_y:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate_z:n {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotate_z:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨angle in radians⟩%>}#/%expl3
\transform_rotated:n {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated:nnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated_x:n {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated_x:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated_y:n {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated_y:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated_z:n {%<⟨angle in degrees⟩%>}#/%expl3
\transform_rotated_z:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨angle in degrees⟩%>}#/%expl3
\transform_save:n {%<⟨name⟩%>}#/%expl3
\transform_scale:nn {%<⟨sx⟩%>} {%<⟨sy⟩%>}#/%expl3
\transform_scale:nnn {%<⟨sx⟩%>} {%<⟨sy⟩%>} {%<⟨sz⟩%>}#/%expl3
\transform_scale:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨sx⟩%>} {%<⟨sy⟩%>}#/%expl3
\transform_scale:nnnnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨sx⟩%>} {%<⟨sy⟩%>} {%<⟨sz⟩%>}#/%expl3
\transform_shear:nn {%<⟨xy coeff⟩%>} {%<⟨yx coeff⟩%>}#/%expl3
\transform_shear:nnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨xy coeff⟩%>} {%<⟨yx coeff⟩%>}#/%expl3
\transform_shear:nnnnnn {%<⟨xy coeff⟩%>} {%<⟨xz coeff⟩%>} {%<⟨yx coeff⟩%>} {%<⟨yz coeff⟩%>} {%<⟨zx coeff⟩%>} {%<⟨zy coeff⟩%>}#/%expl3
\transform_shear:nnnnnnnnn {%<⟨x⟩%>} {%<⟨y⟩%>} {%<⟨z⟩%>} {%<⟨xy coeff⟩%>} {%<⟨xz coeff⟩%>} {%<⟨yx coeff⟩%>} {%<⟨yz coeff⟩%>} {%<⟨zx coeff⟩%>} {%<⟨zy coeff⟩%>}#/%expl3
\transform_shift:nn {%<⟨dx⟩%>} {%<⟨dy⟩%>}#/%expl3
\transform_shift:nnn {%<⟨dx⟩%>} {%<⟨dy⟩%>} {%<⟨dz⟩%>}#/%expl3
