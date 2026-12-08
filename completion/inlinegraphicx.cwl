# inlinegraphicx package
# Matthew Bertucci 2026/12/03 for v0.20e

#include:graphicx

#keyvals:\usepackage/inlinegraphicx#c
inherit#true,false
#endkeyvals

\includegraphicsdatapdfuse{name}{width}
\includegraphicsdatapdf{name}{width px}{height px}{DeviceRGB|DeviceGray}{hexa}
\includegraphicsdata{file name%file}{base64 text}
\inlinegraphics*<includegraphics keys>{imagefile}#g
\inlinegraphics*[keyvals]<includegraphics keys>{imagefile}#g
\inlinegraphics*[keyvals]{imagefile}#g
\inlinegraphics*{imagefile}#g
\inlinegraphics<includegraphics keys>{imagefile}#g
\inlinegraphics[keyvals]<includegraphics keys>{imagefile}#g
\inlinegraphics[keyvals]{imagefile}#g
\inlinegraphicspath{dir-list%definition}
\inlinegraphics{imagefile}#g
\inlinegraphicxsetup{keyvals}
\safeincludegraphics[includegraphics keys]{imagefile}#g
\safeincludegraphics{imagefile}#g
