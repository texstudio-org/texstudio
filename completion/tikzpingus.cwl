# tikzpingus package
# Matthew Bertucci 2026/12/24 for v1.5

#include:etoolbox
#include:tikz
#include:tikzlibraryintersections
#include:tikzlibraryshadings
#include:tikzlibrarypatterns.meta
#include:tikzlibrarydecorations.pathmorphing
#include:tikzlibraryshapes.symbols
#include:tikzlibraryshapes.geometric

#keyvals:\usepackage/tikzpingus#c
glows
manual-layers
#endkeyvals

#ifOption:glows
#include:tikzlibraryfadings
#endif

\pingu
\pingu[options%keyvals]
\pingudefaults{options%keyvals}
\pingudefaultsappend{options%keyvals}

#keyvals:\pingu#c,\pingudefaults#c,\pingudefaultsappend#c
anchor=%<anchor or point%>
right of=%<name:distance%>
left of=%<name:distance%>
above of=%<name:distance%>
below of=%<name:distance%>
random from={{%<keyvals1%>}{%<keyvals2%>}%<...%>}
name=%<text%>
scale=%<factor%>
meta-dots#true,false
left foot=#none,normal,sit,simple,back,chubby,!random
left foot color=#%color
left foot none=#%color
left foot normal=#%color
left foot sit=#%color
left foot simple=#%color
left foot back=#%color
left foot chubby=#%color
right foot=#none,normal,sit,simple,back,chubby,!random
right foot color=#%color
right foot none=#%color
right foot normal=#%color
right foot sit=#%color
right foot simple=#%color
right foot back=#%color
right foot chubby=#%color
feet=#none,normal,sit,simple,back,chubby,!random
feet color=#%color
feet none=#%color
feet normal=#%color
feet sit=#%color
feet simple=#%color
feet back=#%color
feet chubby=#%color
body main=#%color
body head=#%color
body=#%color
body front=#%color
body type=#none,normal,chubby,legacy,tilt-right,tilt-left,!random
height=##L
small size
normal size
large size
left eye=#none,normal,vertical,shiny,wink,shock,devil,sad,angry,hearts,!random
left eye color=#%color
left eye second color=#%color
left eye none=#%color
left eye normal=#%color
left eye vertical=#%color
left eye shiny=#%color
left eye wink=#%color
left eye shock=#%color
left eye devil=#%color
left eye sad=#%color
left eye angry=#%color
left eye hearts=#%color
right eye=#none,normal,vertical,shiny,wink,shock,devil,sad,angry,hearts,!random
right eye color=#%color
right eye second color=#%color
right eye none=#%color
right eye normal=#%color
right eye vertical=#%color
right eye shiny=#%color
right eye wink=#%color
right eye shock=#%color
right eye devil=#%color
right eye sad=#%color
right eye angry=#%color
right eye hearts=#%color
eyes=#none,normal,vertical,shiny,wink,shock,devil,sad,angry,hearts,critical,!random
eyes color=#%color
eyes second color=#%color
eyes none=#%color
eyes normal=#%color
eyes vertical=#%color
eyes shiny=#%color
eyes wink=#%color
eyes shock=#%color
eyes devil=#%color
eyes sad=#%color
eyes angry=#%color
eyes hearts=#%color
eyes critical=#%color
left wing=#none,normal,wave,raise,grab,shock,hug
left wing color=#%color
left wing none=#%color
left wing normal=#%color
left wing wave=#%color
left wing raise=#%color
left wing grab=#%color
left wing shock=#%color
left wing hug=#%color
right wing=#none,normal,wave,raise,grab,shock,hug
right wing color=#%color
right wing none=#%color
right wing normal=#%color
right wing wave=#%color
right wing raise=#%color
right wing grab=#%color
right wing shock=#%color
right wing hug=#%color
wings=#none,normal,wave,raise,grab,shock,hug,!random
wings color=#%color
wings none=#%color
wings normal=#%color
wings wave=#%color
wings raise=#%color
wings grab=#%color
wings shock=#%color
wings hug=#%color
hair 1 color=#%color
hair 2 color=#%color
hair 3 color=#%color
hair 4 color=#%color
hair 5 color=#%color
hairs color=#%color
hairstyle=#none,normal,!random
hairstyle none=#%color
hairstyle normal=#%color
bill=#none,normal,foreground,flat,open,smile,pointed,angry,!random
bill color=#%color
bill above#true,false
bill none=#%color
bill normal=#%color
bill foreground=#%color
bill flat=#%color
bill open=#%color
bill smile=#%color
bill pointed=#%color
bill angry=#%color
:line
:fill
:ghost parts
:ghost parts=%<opacity%>
:ghost
:ghost=%<opacity%>
:devil
:devil=#%color
:hide
:back
:pingu={%<options%>}
:toast
:mix=%<color mix%>
:mix-draw=%<color mix%>
:mix-all=%<color mix%>
heart
heart=#%color
vampire teeth
vampire teeth=#%color
tie
tie=#%color
tie knot=#%color
tie length=##L
tie offset=##L
tie width=##L
tie pattern=%<TeX code%>
tie dots
tie dots=#%color
bow tie
bow tie=#%color
bow tie b=#%color
bow tie knot=#%color
bow tie offset=##L
cup
cup=#%color
cup straw=#%color
cup steam=#%color
cup steam shift=##L
cup steam opacity=%<factor%>
medal
medal=#%color
medal band=#%color
medal shade=#%color
medal shade width=##L
medal text=%<text%>
gold medal
gold medal=%<text%>
silver medal
silver medal=%<text%>
bronze medal
bronze medal=%<text%>
rectmedal
rectmedal=#%color
rectmedal band=#%color
rectmedal shade=#%color
rectmedal width=##L
rectmedal height=##L
rectmedal shade width=##L
rectmedal text=%<text%>
gold rectmedal
gold rectmedal=%<text%>
silver rectmedal
silver rectmedal=%<text%>
bronze rectmedal
bronze rectmedal=%<text%>
eye patch left
eye patch left=#%color
eye patch right
eye patch right=#%color
monocle left
monocle left=#%color
monocle left glass=#%color
monocle left opacity=%<factor%>
monocle left string=#%color
monocle left string length=##L
monocle left blob=#%color
monocle right
monocle right=#%color
monocle right glass=#%color
monocle right opacity=%<factor%>
monocle right string=#%color
monocle right string length=##L
monocle right blob=#%color
pants
pants=#%color
pants bands#true,false
pants button left=#%color
pants button right=#%color
pants buttons=#%color
pants button left shade=#%color
pants button right shade=#%color
pants buttons shade=#%color
pants no buttons
pants extra height=##L
glow=#%color
glow thick=#%color
glow solid=#%color
glow steps={%<num1,num2,...%>}
glow function={%<function%>}
glow width function={%<function%>}
eye frame=#%color
glasses
glasses=#%color
glasses left fill=#%color
glasses right fill=#%color
glasses fill=#%color
glasses left opacity=%<factor%>
glasses right opacity=%<factor%>
glasses opacity=%<factor%>
glasses line width=##L
sun glasses
sun glasses=#%color
glasses round
glasses round=#%color
glasses round left fill=#%color
glasses round right fill=#%color
glasses round fill=#%color
glasses round left opacity=%<factor%>
glasses round right opacity=%<factor%>
glasses round opacity=%<factor%>
glasses round line width=##L
sun glasses round
sun glasses round=#%color
devil horns
devil horns=#%color
devil wings
devil wings=#%color
devil wings b=#%color
belt
belt=#%color
belt knot color=#%color
bunny ears
bunny ears=#%color
bunny ears band=#%color
bunny ears b=#%color
head band
head band=#%color
head band bend=%<degrees%>
head band angle=%<degrees%>
head band upper angle=%<degrees%>
head band knot#true,false
head band knot color=#%color
head band knot a color=#%color
head band knot b color=#%color
head band bands#true,false
head band bands a color=#%color
head band bands b color=#%color
rook
rook=#%color
rook back=#%color
rook hatch#true,false
rook shade=#%color
halo
halo=#%color
halo raise=##L
halo position={%<angle%>:(%<x,y%>){%<scale%>}}
halo glow#true,false
halo above#true,false
strawhat
strawhat=#%color
strawhat ribbon=#%color
strawhat position={%<angle%>:(%<x,y%>){%<scale%>}}
hat
hat=#%color
hat ribbon=#%color
hat base=#%color
hat coronal=#%color
hat position={%<angle%>:(%<x,y%>){%<scale%>}}
graduate
graduate=#%color
graduate top=#%color
graduate tilt=##L
graduate tassel=#%color
graduate tassel drop=#%color
graduate tassel start={(%<x,y%>)}
graduate tassel width=##L
graduate tassel length=##L
graduate tassel drop size=##L
graduate position={%<angle%>:(%<x,y%>){%<scale%>}}
space helmet
space helmet=#%color
space helmet glass=#%color
space helmet glass opacity=%<factor%>
space helmet position={%<angle%>:(%<x,y%>){%<scale%>}}
mitra
mitra=#%color
mitra height
mitra background=#%color
mitra overset=##L
mitra lower angle=%<degrees%>
mitra upper angle=%<degrees%>
mitra lower band=#%color
mitra lower band height=%<factor%>
mitra upper band=#%color
mitra upper band height=%<factor%>
mitra center band=#%color
mitra center band width=%<factor%>
mitra position{%<angle%>:(%<x,y%>){%<scale%>}}
witch hat
witch hat=#%color
witch hat ribbon=#%color
witch hat base=#%color
witch hat coronal=#%color
witch hat band=#%color
witch hat position={%<angle%>:(%<x,y%>){%<scale%>}}
conical hat
conical hat=#%color
conical hat rounding=##L
conical hat shade=#%color
conical hat height=##L
conical hat width=##L
conical hat position={%<angle%>:(%<x,y%>){%<scale%>}}
cap
cap=#%color
cap padding=##L
cap extra height=##L
construction helmet
construction helmet=#%color
construction helmet padding=##L
construction helmet extra height=##L
construction helmet position={%<angle%>:(%<x,y%>){%<scale%>}}
detective cap
detective cap
detective cap padding
detective cap position
drums
drums=#%color
drums center band=#%color
drums center side=#%color
drums center text=%<text%>
drums left base=#%color
drums left band=#%color
drums left side=#%color
drums left color=#%color
drums right base=#%color
drums right band=#%color
drums right side=#%color
drums right color=#%color
crown
crown=#%color
crown 3d#true,false
crown back=#%color
crown front bend=%<degrees%>
crown back bend=%<degrees%>
crown gem shade#true,false
crown gem colors={%<clr1%>}{%<clr2%>}{%<clr3%>}{%<clr4%>}{%<clr5%>}{%<clr6%>}{%<clr7%>}
crown gem ring=#%color
crown position={%<angle%>:(%<x,y%>){%<scale%>}}
crown 2d
crown 2d=#%color
princess crown
princess crown=#%color
princess crown 3d#true,false
princess crown back=#%color
princess crown front bend=%<degrees%>
princess crown back bend=%<degrees%>
princess crown gem shade#true,false
princess crown bobbles#true,false
princess crown gem colors={%<clr1%>}{%<clr2%>}{%<clr3%>}{%<clr4%>}
princess crown gem ring=#%color
princess crown position={%<angle%>:(%<x,y%>){%<scale%>}}
princess crown 2d
princess crown 2d=#%color
cake-hat
cake-hat=#%color
cake-hat top=#%color
cake-hat shade=#%color
cake-hat candle=#%color
cake-hat candle fire=#%color
cake-hat candle fire 2=#%color
cake-hat candle fire 3=#%color
cake-hat candle wick=#%color
cake-hat candle shade=#%color
cake-hat candle back=#%color
cake-hat outline=#%color
cake-hat outline width=##L
cake-hat position={%<angle%>:(%<x,y%>){%<scale%>}}
pumpkin-hat
pumpkin-hat=#%color
pumpkin-hat stalk=#%color
pumpkin-hat stalk top=#%color
pumpkin-hat stripe a=#%color
pumpkin-hat stripe b=#%color
pumpkin-hat stripe c=#%color
pumpkin-hat outline=#%color
pumpkin-hat outline width=##L
pumpkin-hat position={%<angle%>:(%<x,y%>){%<scale%>}}
jack o lantern
jack o lantern=#%color
jack o lantern stalk=#%color
jack o lantern stalk top=#%color
jack o lantern stripe a=#%color
jack o lantern stripe b=#%color
jack o lantern stripe c=#%color
jack o lantern back stripe a=#%color
jack o lantern back stripe b=#%color
jack o lantern back stripe c=#%color
jack o lantern background=#%color
jack o lantern outline=#%color
jack o lantern outline width=##L
jack o lantern width=##L
jack o lantern height=##L
jack o lantern position={%<angle%>:(%<x,y%>){%<scale%>}}
jack o lantern helmet=#%color
bee
bee=#%color
bee body=#%color
bee wings=#%color
bee mouth=#%color
bee eyes=#%color
bee blush=#%color
bee position={%<angle%>:(%<x,y%>){%<scale%>}}
on horse
on horse=#%color
on horse flip#true,false
on horse donkey#true,false
on horse reindeer#true,false
on horse antlers=#%color
on horse fur=#%color
on horse reindeer nose=#%color
on horse has base#true,false
on horse has bounding box#true,false
on horse draw=#%color
on horse mane=#%color
on horse mane draw=#%color
on horse thatch=#%color
on horse thatch draw=#%color
on horse tail=#%color
on horse tail draw=#%color
on horse eyes=#%color
on horse mouth=#%color
on horse nose=#%color
on horse ears=#%color
on horse base=#%color
on horse base draw=#%color
on horse base shade=#%color
on horse base shade draw=#%color
on horse front left hoof=#%color
on horse front right hoof=#%color
on horse back left hoof=#%color
on horse back right hoof=#%color
on horse front hoofs=#%color
on horse back hoofs=#%color
on horse hoofs=#%color
on horse xshift=##L
on horse yshift=##L
on horse scale=%<factor%>
horse behind
horse behind=#%color
vr-headset
vr-headset=#%color
vr-headset band=#%color
vr-headset band top=#%color
vr-headset hair
vr-headset text=%<text%>
vr-headset text color=#%color
headphone
headphone=#%color
headphone left=#%color
headphone right=#%color
headphone left outer=#%color
headphone right outer=#%color
headphone outer=#%color
headphone left inner=#%color
headphone right inner=#%color
headphone inner=#%color
santa hat
santa hat=#%color
santa hat second=#%color
santa hat bobble=#%color
santa beard
santa beard=#%color
santa beard string=#%color
snowball left
snowball left=#%color
snowball left size=##L
snowball left xshift=##L
snowball left yshift=##L
snowball right
snowball right=#%color
snowball right size=##L
snowball right xshift=##L
snowball right yshift=##L
basket left
basket left=#%color
basket left back=#%color
basket left egg a=#%color
basket left egg b=#%color
basket left egg c=#%color
basket left xshift=##L
basket left yshift=##L
basket right
basket right=#%color
basket right back=#%color
basket right egg a=#%color
basket right egg b=#%color
basket right egg c=#%color
basket right xshift=##L
basket right yshift=##L
wool hat
wool hat=#%color
wool hat second=#%color
wool hat bobble=#%color
deer hat
deer hat=#%color
deer hat b=#%color
deer hat band=#%color
flip-flops
flip-flops=#%color
flip-flops base left=#%color
flip-flops base right=#%color
flip-flops band left=#%color
flip-flops band right=#%color
flip-flops color right=#%color
shoes
shoes=#%color
shoes base left=#%color
shoes base right=#%color
shoes color right=#%color
sneaker
sneaker=#%color
sneaker base left=#%color
sneaker base right=#%color
sneaker front left=#%color
sneaker front right=#%color
sneaker side left=#%color
sneaker side right=#%color
sneaker band left=#%color
sneaker band right=#%color
sneaker color right=#%color
mask
mask=#%color
mask band=#%color
mask line width=##L
mask band inner=#%color
mask band outer=#%color
blush
blush=#%color
blush second=#%color
blush opacity=%<factor%>
marks
marks=#%color
marks shape=#air,water,earth,fire,lightning
marks cheeks
marks cheeks=#%color
marks glow=#%color
marks head#true,false
marks wings#true,false
marks opacity=%<factor%>
marks scale=%<factor%>
marks lines#true,false
marks lines color=#%color
marks lines width=##L
water arch
water arch=#%color
water arch height=##L
water arch glow
water arch glow=#%color
water arch stream=#%color
water arch foam=#%color
water arch drops=#%color
water arch width=##L
water arch spread=##L
water arch opacity=%<factor%>
water arch behind#true,false
water curl
water curl=#%color
water curl glow
water curl glow=#%color
water curl flip#true,false
water curl stream=#%color
water curl foam=#%color
water curl size=%<factor%>
water curl raise=##L
water curl opacity=%<factor%>
fire aura
fire aura=#%color
fire aura glow
fire aura glow=#%color
fire aura second=#%color
fire aura third=#%color
fire aura sparks=#%color
fire aura size=%<factor%>
fire aura height=%<factor%>
fire aura raise=##L
fire aura opacity=%<factor%>
fire aura flip#true,false
water aura
water aura=#%color
water aura glow
water aura glow=#%color
water aura second=#%color
water aura third=#%color
water aura sparks=#%color
water aura size=%<factor%>
water aura height=%<factor%>
water aura raise=##L
water aura opacity=%<factor%>
water aura flip#true,false
fire floor
fire floor=#%color
fire floor glow
fire floor glow=#%color
fire floor second=#%color
fire floor third=#%color
fire floor sparks=#%color
fire floor size=%<factor%>
fire floor height=%<factor%>
fire floor raise=##L
fire floor opacity=%<factor%>
fire floor flip#true,false
water floor
water floor=#%color
water floor glow
water floor glow=#%color
water floor second=#%color
water floor third=#%color
water floor sparks=#%color
water floor size=%<factor%>
water floor height=%<factor%>
water floor raise=##L
water floor opacity=%<factor%>
water floor flip#true,false
air floor
air floor=#%color
air floor glow
air floor glow=#%color
air floor second=#%color
air floor third=#%color
air floor sparks=#%color
air floor size=%<factor%>
air floor height=%<factor%>
air floor raise=##L
air floor opacity=%<factor%>
air floor flip#true,false
earth floor
earth floor=#%color
earth floor glow
earth floor glow=#%color
earth floor moss=#%color
earth floor second=#%color
earth floor third=#%color
earth floor sparks=#%color
earth floor size=%<factor%>
earth floor height=%<factor%>
earth floor raise=##L
earth floor opacity=%<factor%>
earth floor flip#true,false
earth moss=#%color
earth aura
earth aura=#%color
earth aura glow
earth aura glow=#%color
earth aura moss=#%color
earth aura second=#%color
earth aura third=#%color
earth aura sparks=#%color
earth aura size=%<factor%>
earth aura height=%<factor%>
earth aura raise=##L
earth aura opacity=%<factor%>
earth aura flip#true,false
lightning aura
lightning aura=#%color
lightning aura glow
lightning aura glow=#%color
lightning aura second=#%color
lightning aura third=#%color
lightning aura sparks=#%color
lightning aura size=%<factor%>
lightning aura height=%<factor%>
lightning aura raise=##L
lightning aura opacity=%<factor%>
lightning aura flip#true,false
wind swirl
wind swirl=#%color
wind swirl flip#true,false
wind swirl glow
wind swirl glow=#%color
wind swirl leaves
wind swirl leaves=#%color
wind swirl second=#%color
wind swirl back=#%color
wind swirl size=%<factor%>
wind swirl height=%<factor%>
wind swirl raise=##L
wind swirl opacity=%<factor%>
beads
beads=#%color
beads pendant
beads pendant=#%color
beads second=#%color
beads size=##L
beads drop=##L
topknot
topknot=#%color
topknot pin
topknot pin=#%color
topknot ribbon ends
topknot ribbon ends=#%color
topknot emblem
topknot emblem=#%color
topknot emblem shape=#air,water,earth,fire,lightning
topknot position={%<angle%>:(%<x,y%>){%<scale%>}}
topknot ribbon=#%color
topknot shine=#%color
banner=%<text%>
banner band=#%color
banner text color=#%color
banner stick left color=#%color
banner stick right color=#%color
banner sticks color=#%color
banner stick left length=##L
banner stick right length=##L
banner sticks length=##L
banner raise=##L
banner height=##L
banner font=%<font commands%>
banner bent=%<degrees%>
left wing item angle=%<degrees%>
left wing item flip#true,false
right wing item angle=%<degrees%>
right wing item flip#true,false
lollipop left
lollipop left=#%color
lollipop left handle=#%color
lollipop left second=#%color
lollipop right
lollipop right=#%color
lollipop right handle=#%color
lollipop right second=#%color
ice cream left
ice cream left=#%color
ice cream left second=#%color
ice cream left cherry
ice cream left cherry=#%color
ice cream left cone=#%color
ice cream left waffle=#%color
ice cream right
ice cream right=#%color
ice cream right second=#%color
ice cream right cherry
ice cream right cherry=#%color
ice cream right cone=#%color
ice cream right waffle=#%color
fire left
fire left=#%color
fire left size=%<factor%>
fire left amount=%<number%>
fire left glow color=#%color
fire left position={%<angle%>:(%<x,y%>){%<scale%>}}
fire left middle=#%color
fire left core=#%color
fire left sparks=#%color
fire left glow=%<factor%>
fire right
fire right=#%color
fire right size=%<factor%>
fire right amount=%<number%>
fire right glow color=#%color
fire right position={%<angle%>:(%<x,y%>){%<scale%>}}
fire right middle=#%color
fire right core=#%color
fire right sparks=#%color
fire right glow=%<factor%>
water left
water left=#%color
water left shape=#stream,ball
water left size=%<factor%>
water left amount=%<number%>
water left glow color=#%color
water left position={%<angle%>:(%<x,y%>){%<scale%>}}
water left stream=#%color
water left foam=#%color
water left drops=#%color
water left glow=%<factor%>
water right
water right=#%color
water right shape=#stream,ball
water right size=%<factor%>
water right amount=%<number%>
water right glow color=#%color
water right position={%<angle%>:(%<x,y%>){%<scale%>}}
water right stream=#%color
water right foam=#%color
water right drops=#%color
water right glow=%<factor%>
earth left
earth left=#%color
earth left moss=#%color
earth left size=%<factor%>
earth left amount=%<number%>
earth left glow color=#%color
earth left position={%<angle%>:(%<x,y%>){%<scale%>}}
earth left light=#%color
earth left shade=#%color
earth left pebbles=#%color
earth left glow=%<factor%>
earth right
earth right=#%color
earth right moss=#%color
earth right size=%<factor%>
earth right amount=%<number%>
earth right glow color=#%color
earth right position={%<angle%>:(%<x,y%>){%<scale%>}}
earth right light=#%color
earth right shade=#%color
earth right pebbles=#%color
earth right glow=%<factor%>
air left
air left=#%color
air left size=%<factor%>
air left amount=%<number%>
air left glow color=#%color
air left position={%<angle%>:(%<x,y%>){%<scale%>}}
air left second=#%color
air left puffs=#%color
air left glow=%<factor%>
air right
air right=#%color
air right size=%<factor%>
air right amount=%<number%>
air right glow color=#%color
air right position={%<angle%>:(%<x,y%>){%<scale%>}}
air right second=#%color
air right puffs=#%color
air right glow=%<factor%>
lightning left
lightning left=#%color
lightning left size=%<factor%>
lightning left amount=%<number%>
lightning left glow color=#%color
lightning left position={%<angle%>:(%<x,y%>){%<scale%>}}
lightning left core=#%color
lightning left forks=#%color
lightning left sparks=#%color
lightning left glow=%<factor%>
lightning right
lightning right=#%color
lightning right size=%<factor%>
lightning right amount=%<number%>
lightning right glow color=#%color
lightning right position={%<angle%>:(%<x,y%>){%<scale%>}}
lightning right core=#%color
lightning right forks=#%color
lightning right sparks=#%color
lightning right glow=%<factor%>
ring staff left
ring staff left=#%color
ring staff left gem
ring staff left gem=#%color
ring staff left rings=#%color
ring staff left grip=#%color
ring staff left length=##L
ring staff left raise=##L
ring staff right
ring staff right=#%color
ring staff right gem
ring staff right gem=#%color
ring staff right rings=#%color
ring staff right grip=#%color
ring staff right length=##L
ring staff right raise=##L
fan left
fan left=#%color
fan left spread=%<degrees%>
fan left folds=#%color
fan left rim=#%color
fan left ribs=#%color
fan left radius=##L
fan left angle=%<degrees%>
fan right
fan right=#%color
fan right spread=%<degrees%>
fan right folds=#%color
fan right rim=#%color
fan right ribs=#%color
fan right radius=##L
fan right angle=%<degrees%>
trail left
trail left=#%color
trail left motion=#swing,up,down,left,right
trail left glow
trail left glow=#%color
trail left flip#true,false
trail left amount=%<number%>
trail left length=%<degrees%>
trail left width=##L
trail left gap=##L
trail left radius=##L
trail left opacity=%<factor%>
trail right
trail right=#%color
trail right motion=#swing,up,down,left,right
trail right glow
trail right glow=#%color
trail right flip#true,false
trail right amount=%<number%>
trail right length=%<degrees%>
trail right width=##L
trail right gap=##L
trail right radius=##L
trail right opacity=%<factor%>
fish left
fish left=#%color
fish left scales=#%color
fish left eye=#%color
fish right
fish right=#%color
fish right scales=#%color
fish right eye=#%color
flower left
flower left=#%color
flower left size=##L
flower left center=#%color
flower left center size=##L
flower left stem=#%color
flower left stem length=##L
flower left stem width=##L
flower left stem tilt=##L
flower left petal count=%<integer%>
flower left petal width=##L
flower left petal start angle=%<degrees%>
flower left petal peak=%<factor%>
flower right
flower right=#%color
flower right size=##L
flower right center=#%color
flower right center size=##L
flower right stem=#%color
flower right stem length=##L
flower right stem width=##L
flower right stem tilt=##L
flower right petal count=%<integer%>
flower right petal width=##L
flower right petal start angle=%<degrees%>
flower right petal peak=%<factor%>
cane left
cane left=#%color
cane left raise=##L
cane right
cane right=#%color
cane right raise=##L
hand cast left=%<text%>
hand cast left color=#%color
hand cast right=%<text%>
hand cast right color=#%color
sign post left
sign post left=%<text%>
sign post left color=#%color
sign post left font color=#%color
sign post right
sign post right=%<text%>
sign post right color=#%color
sign post right font color=#%color
lightsaber left
lightsaber left=#%color
lightsaber left handle=#%color
lightsaber left deco=#%color
lightsaber left ribbs=#%color
lightsaber left button=#%color
lightsaber left button b=#%color
lightsaber left double#true,alse
lightsaber left color b=#%color
lightsaber left length=##L
lightsaber left length b=##L
lightsaber left yshift=##L
lightsaber left glow#true,false
lightsaber left solid
lightsaber left glow core=#%color
lightsaber left outer glow factor=%<factor%>
lightsaber left disabled
lightsaber right
lightsaber right=#%color
lightsaber right handle=#%color
lightsaber right deco=#%color
lightsaber right ribbs=#%color
lightsaber right button=#%color
lightsaber right button b=#%color
lightsaber right double#true,alse
lightsaber right color b=#%color
lightsaber right length=##L
lightsaber right length b=##L
lightsaber right yshift=##L
lightsaber right glow#true,false
lightsaber right solid
lightsaber right glow core=#%color
lightsaber right outer glow factor=%<factor%>
lightsaber right disabled
light-staff left
light-staff left=#%color
light-staff left length=##L
light-staff left glow length=##L
light-staff left head=#%color
light-staff left staff=#%color
light-staff left core=#%color
light-staff left core width=##L
light-staff left outer glow factor=%<factor%>
light-staff right
light-staff right=#%color
light-staff right length=##L
light-staff right glow length=##L
light-staff right head=#%color
light-staff right staff=#%color
light-staff right core=#%color
light-staff right core width=##L
light-staff right outer glow factor=%<factor%>
broom left
broom left=#%color
broom left length=##L
broom left shift=##L
broom left band=#%color
broom left bristles a=#%color
broom left bristles b=#%color
broom left bristles c=#%color
broom right
broom right=#%color
broom right length=##L
broom right shift=##L
broom right band=#%color
broom right bristles a=#%color
broom right bristles b=#%color
broom right bristles c=#%color
guitar left
guitar left=#%color
guitar left side color=#%color
guitar left tint color=#%color
guitar left outline color=#%color
guitar left fret color=#%color
guitar left fret side color=#%color
guitar left head color=#%color
guitar left strings color=#%color
guitar left peg color=#%color
guitar left strings end color=#%color
guitar left pickup color=#%color
guitar left fret lines color=#%color
guitar left strings shift=##L
guitar right
guitar right=#%color
guitar right side color=#%color
guitar right tint color=#%color
guitar right outline color=#%color
guitar right fret color=#%color
guitar right fret side color=#%color
guitar right head color=#%color
guitar right strings color=#%color
guitar right peg color=#%color
guitar right strings end color=#%color
guitar right pickup color=#%color
guitar right fret lines color=#%color
guitar right strings shift=##L
flag left
flag left=#%color
flag left pole=#%color
flag left bobble=#%color
flag left code={%<code%>}
pride flag left
pride flag left=#%color
german flag left
german flag left=#%color
flag right
flag right=#%color
flag right pole=#%color
flag right bobble=#%color
flag right code={%<code%>}
pride flag right
pride flag right=#%color
german flag right
german flag right=#%color
present left
present left=#%color
present left width=##L
present left height=##L
present left ribbon=#%color
present left band=#%color
present left band width=##L
present left xshift=##L
present left yshift=##L
present left band second height=##L
present left band second yshift=##L
present left lid=#%color
present left lid height=##L
present left lid overhang=##L
present left lid yshift=##L
present left lid band=#%color
present right
present right=#%color
present right width=##L
present right height=##L
present right ribbon=#%color
present right band=#%color
present right band width=##L
present right xshift=##L
present right yshift=##L
present right band second height=##L
present right band second yshift=##L
present right lid=#%color
present right lid height=##L
present right lid overhang=##L
present right lid yshift=##L
present right lid band=#%color
staff left
staff left=#%color
staff left length=##L
staff left raise=##L
staff left code={%<TikZ code%>}
staff left code app={%<TikZ code%>}
staff left code app pre={%<TikZ code%>}
spear left
spear left=#%color
cross left
cross left=#%color
staff right
staff right=#%color
staff right length=##L
staff right raise=##L
staff right code={%<TikZ code%>}
staff right code app={%<TikZ code%>}
staff right code app pre={%<TikZ code%>}
spear right
spear right=#%color
cross right
cross right=#%color
hammer left
hammer left=#%color
hammer left handle length=##L
hammer left handle shift=##L
hammer left width=##L
hammer left height=##L
hammer left xshift=##L
hammer left yshift=##L
hammer left handle=#%color
hammer left with knob
hammer left with knob=#%color
hammer right
hammer right=#%color
hammer right handle length=##L
hammer right handle shift=##L
hammer right width=##L
hammer right height=##L
hammer right xshift=##L
hammer right yshift=##L
hammer right handle=#%color
hammer right with knob
hammer right with knob=#%color
drum stick left
drum stick left=#%color
drum stick left handle length=##L
drum stick left handle shift=##L
drum stick left xshift=##L
drum stick left yshift=##L
drum stick left handle=#%color
drum stick right
drum stick right=#%color
drum stick right handle length=##L
drum stick right handle shift=##L
drum stick right xshift=##L
drum stick right yshift=##L
drum stick right handle=#%color
microphone left
microphone left=#%color
microphone left handle length=##L
microphone left handle shift=##L
microphone left xshift=##L
microphone left yshift=##L
microphone left handle=#%color
microphone right
microphone right=#%color
microphone right handle length=##L
microphone right handle shift=##L
microphone right xshift=##L
microphone right yshift=##L
microphone right handle=#%color
magnifier left
magnifier left=#%color
magnifier left handle length=##L
magnifier left handle shift=##L
magnifier left size=##L
magnifier left glass=#%color
magnifier left opacity=%<factor%>
magnifier left thick=##L
magnifier left xshift=##L
magnifier left yshift=##L
magnifier right
magnifier right=#%color
magnifier right handle length=##L
magnifier right handle shift=##L
magnifier right size=##L
magnifier right glass=#%color
magnifier right opacity=%<factor%>
magnifier right thick=##L
magnifier right xshift=##L
magnifier right yshift=##L
sword left
sword left=#%color
sword left handle length=##L
sword left handle shift=##L
sword left xshift=##L
sword left yshift=##L
sword left handle=#%color
sword left guard=#%color
sword left shade=#%color
sword left shade opacity=%<factor%>
sword left length=##L
sword left width=##L
sword right
sword right=#%color
sword right handle length=##L
sword right handle shift=##L
sword right xshift=##L
sword right yshift=##L
sword right handle=#%color
sword right guard=#%color
sword right shade=#%color
sword right shade opacity=%<factor%>
sword right length=##L
sword right width=##L
plank left
plank left=#%color
plank left width=##L
plank left height=##L
plank left xshift=##L
plank left yshift=##L
plank right
plank right=#%color
plank right width=##L
plank right height=##L
plank right xshift=##L
plank right yshift=##L
laptop left
laptop left=#%color
laptop left bracket=#%color
laptop left lower=#%color
laptop left key=#%color
laptop left display=#%color
laptop left content={%<TikZ code%>}
laptop left mid={%<code%>}
laptop right
laptop right=#%color
laptop right bracket=#%color
laptop right lower=#%color
laptop right key=#%color
laptop right display=#%color
laptop right content={%<TikZ code%>}
laptop right mid={%<code%>}
devil fork left
devil fork left=#%color
devil fork left second=#%color
devil fork left length=##L
devil fork right
devil fork right=#%color
devil fork right second=#%color
devil fork right length=##L
horse left
horse left=#%color
horse left flip#true,false
horse left donkey#true,false
horse left reindeer#true,false
horse left antlers=#%color
horse left fur=#%color
horse left reindeer nose=#%color
horse left has base#true,false
horse left draw=#%color
horse left mane=#%color
horse left mane draw=#%color
horse left thatch=#%color
horse left thatch draw=#%color
horse left tail=#%color
horse left tail draw=#%color
horse left eyes=#%color
horse left mouth=#%color
horse left nose=#%color
horse left ears=#%color
horse left base=#%color
horse left base draw=#%color
horse left base shade=#%color
horse left base shade draw=#%color
horse left front left hoof=#%color
horse left front right hoof=#%color
horse left back left hoof=#%color
horse left back right hoof=#%color
horse left front hoofs=#%color
horse left back hoofs=#%color
horse left hoofs=#%color
horse left xshift=##L
horse left yshift=##L
horse left on base
horse right
horse right=#%color
horse right flip#true,false
horse right donkey#true,false
horse right reindeer#true,false
horse right antlers=#%color
horse right fur=#%color
horse right reindeer nose=#%color
horse right has base#true,false
horse right draw=#%color
horse right mane=#%color
horse right mane draw=#%color
horse right thatch=#%color
horse right thatch draw=#%color
horse right tail=#%color
horse right tail draw=#%color
horse right eyes=#%color
horse right mouth=#%color
horse right nose=#%color
horse right ears=#%color
horse right base=#%color
horse right base draw=#%color
horse right base shade=#%color
horse right base shade draw=#%color
horse right front left hoof=#%color
horse right front right hoof=#%color
horse right back left hoof=#%color
horse right back right hoof=#%color
horse right front hoofs=#%color
horse right back hoofs=#%color
horse right hoofs=#%color
horse right xshift=##L
horse right yshift=##L
horse right on base
cloak
cloak=#%color
cloak collar=#%color
cloak lining=#%color
cloak sleeves=#%color
cloak hem=#%color
cloak spread=##L
cloak wings#true,false
cape
cape=#%color
shirt
shirt=#%color
shirt raise=##L
shirt padding=##L
shirt button top=#%color
shirt button middle=#%color
shirt button bottom=#%color
shirt buttons=#%color
shirt button top shade=#%color
shirt button middle shade=#%color
shirt button bottom shade=#%color
shirt buttons shade=#%color
shirt no buttons
shirt above
second shirt
second shirt=#%color
second shirt raise=##L
second shirt neck=#%color
scarf
scarf=#%color
scarf stripes=#%color
scarf no stripes
scarf fringe=#%color
scarf end=#left,right,none
scarf end length=##L
scarf raise=##L
scarf thickness=##L
robe
robe=#%color
robe fur
robe fur=#%color
robe flip#true,false
robe sleeves#true,false
robe trim=#%color
robe hem=#%color
robe hem height=##L
robe sash=#%color
robe knot=#%color
robe knot position=##L
robe sash height=##L
robe sash raise=##L
robe sleeves color=#%color
robe cuffs=#%color
robe sleeves length=##L
mantle front
mantle front=#%color
mantle front clasp=#%color
mantle front trim=#%color
mantle front collar=#%color
mantle front length=##L
water clan
water clan
fire clan
fire clan
earth clan
earth clan
air clan
air clan
xshift=##L
yshift=##L
#endkeyvals

!hide#B

# not documented
\basew#S
\basicfeetbend#S
\eyebaseang#S
\pengu[options]#S
\pinguanglehl#S
\pinguanglehr#S
\pingulightsaberfactor#S
\pingupathxbowtieknot#S
\pingupathxbowtieleft#S
\pingupathxbowtieright#S
\pingupathxtie#S
\pingupathxtieknot#S
\pingupathwitchhatupper#S
\pingulibpathprefix#S
