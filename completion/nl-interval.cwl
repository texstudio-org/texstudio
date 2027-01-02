# nl-interval package
# Matthew Bertucci 2026/12/21 for v2.0

#include:tikz
#include:tikzlibraryfadings
#include:tikzlibrarypatterns

#keyvals:\usepackage/nl-interval#c
tkz#true,false
#endkeyvals

#ifOption:tkz
#include:tkz-base
#endif
#ifOption:tkz=true
#include:tkz-base
#endif


\nlAxisX{min}{max}
\nlinfnum{number}{o or c}
\nlinfnum[options%keyvals]{number}[sub]{o or c}[height]
\nlnuminf{number}{o or c}
\nlnuminf[options%keyvals]{number}[sub]{o or c}[height]
\nlnumnum{number1}{o or c}{number2}{o or c}
\nlnumnum[options%keyvals]{number1}[sub1]{o or c}{number2}[sub2]{o or c}[height]

#keyvals:\nlinfnum#c,\nlnuminf#c,\nlnumnum#c
pattern=%<pattern%>
color=#%color
#endkeyvals

\nlset{options%keyvals}

#keyvals:\nlset
height=%<number%>
radius=##L
fill=#%color
axis label=%<text%>
axis left space=%<number%>
axis right space=%<number%>
#endkeyvals
