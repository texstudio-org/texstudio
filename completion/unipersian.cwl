# unipersian package
# Matthew Bertucci 2026/12/04 for v1.0.0

#include:iftex
#include:xkeyval
#include:babelbidi
#include:fontspec

#keyvals:\usepackage/unipersian#c
main=%<language%>
englishprovide=
persianprovide=
encodings={%<list of encodings%>}
quickindex
quickindex-variant1
quickindex-variant2
quickindex-variant=#one,two,three
Kashida=#on,off
localize=#on,off
shahanshahi
# options passed to babelbidi
arabmaths
autofootnoterule
bidi=#basic,bidi-r,default
code=%<language%>
extrafootnotefeatures
fontcache#true,false
latin=%<language%>
layout=%<selectors%>
logostyle=#auto,simple
ltr=%<language%>
mintedunicode#true,false
rtl=%<language%>
textwidthfootnoterule
#endkeyvals

#ifOption:Kashida
\KashidaOn
\KashidaOff
#endif
#ifOption:Kashida=on
\KashidaOn
\KashidaOff
#endif

\setpersiantextfont{font}
\setpersiantextfont[font features%keyvals]{font}
\setpersiansansfont{font}
\setpersiansansfont[font features%keyvals]{font}
\setpersianmonofont{font}
\setpersianmonofont[font features%keyvals]{font}
\defpersianfont{command}{font}#d
\defpersianfont{command}[font features%keyvals]{font}#d
\setiranicfont{font}
\setiranicfont[font features%keyvals]{font}
\setnavarfont{font}
\setnavarfont[font features%keyvals]{font}
\setpookfont{font}
\setpookfont[font features%keyvals]{font}
\setsayehfont{font}
\setsayehfont[font features%keyvals]{font}
\setmathdigitfont{font}
\setmathdigitfont[font features%keyvals]{font}
\setmathsfdigitfont{font}
\setmathsfdigitfont[font features%keyvals]{font}

#keyvals:\setpersiantextfont,\setpersiansansfont,\setpersianmonofont,\defpersianfont,\setiranicfont,\setnavarfont,\setpookfont,\setsayehfont,\setmathdigitfont,\setmathsfdigitfont
Alternate=%<feature%>
Annotation=
AutoFakeBold=%<number%>
AutoFakeSlant=%<number%>
BoldFeatures={%<features%>}
BoldFont=%<font name%>
BoldItalicFeatures={%<features%>}
BoldItalicFont=%<font name%>
BoldSlantedFeatures={%<features%>}
BoldSlantedFont=%<font name%>
BoldSwashFeatures={%<features%>}
BoldSwashFont=%<font name%>
CJKShape=#Traditional,Simplified,JIS1978,JIS1983,JIS1990,Expert,NLC
CharacterVariant=%<number%>
CharacterVariant={%<glyph num list%>:%<variety num%>}
CharacterWidth=#Proportional,Full,Half,Thurd,Quarter,AlternateProportional,AlternateHalf,ResetAll
Color=#%color
Colour=#%color
Contextuals=#Swash,SwashOff,Alternate,AlternateOff,WordInitial,WordInitialOff,WordFinal,WordFinalOff,LineFinal,LineFinalOff,Inner,InnerOff,ResetAll
Diacritics=#MarkToBase,MarkToMark,AboveBase,BelowBase,ResetAll
Extension=%<extension%>
FakeBold=%<number%>
FakeSlant=%<number%>
FakeStretch=%<number%>
Font=%<font name%>
FontFace={%<series%>}{%<shape%>}{%<font name%>}
Fractions=#On,Off,Reset,Alternate,ResetAll
HyphenChar=%<character%>
IgnoreFontspecFile
Instance=%<instance%>
ItalicFeatures={%<features%>}
ItalicFont=%<font name%>
Kerning=#On,Off,Reset,Uppercase,ResetAll
KpseOnly
Language=%<language%>
LetterSpace=%<number%>
Letters=#SmallCaps,PetiteCaps,UppercaseSmallCaps,UppercasePetiteCaps,Unicase,Uppercase,Lowercase,ResetAll
Ligatures=#Required,Common,Contextual,Rare,Discretionary,Historic,TeX
LocalForms=#On,Off,Reset
NFSSFamily=%<font family%>
Numbers=#Uppercase,UppercaseOff,Lowercase,LowercaseOff,Lining,LiningOff,OldStyle,OldStyleOff,Proportional,ProportionalOff,Monospaced,MonospacedOff,SlashedZero,SlashedZeroOff,Arabic,ArabicOff,ResetAll
Opacity=%<factor%>
OpticalSize=%<size%>
Ornament=
Path=%<file path%>
PunctuationSpace=%<number%>
RawAxis={%<tag=number%>}
RawFeature=%<feature tag%>
Scale=%<number%>
ScaleAgain=%<number%>
Script=%<name%>
Size=%<number%>
SizeFeatures={%<features%>}
Slant=%<number%>
SlantedFeatures={%<features%>}
SlantedFont=%<font name%>
SmallCapsFeatures={%<features%>}
SmallCapsFont=%<font name%>
Style=#Alternate,Italic,Ruby,Swash,Cursive,Historic,Titling,Uppercase,HorizontalKana,VerticalKana,ResetAll
StylisticAlternates=%<feature%>
StylisticSet=%<set number%>
SwashFeatures={%<features%>}
SwashFont=%<font name%>
UprightFeatures={%<features%>}
UprightFont=%<font name%>
Variant=%<integer%>
Vertical=#RotatedGlyphs,AlternatesForRotation,Alternates,KanaAlternates,Kerning,AlternateMetrics,HalfMetrics,ProportionalMetrics,ResetAll
VerticalPosition=#Superior,Inferior,Numerator,Denominator,ScientificInferior,Ordinal,ResetAll
Weight=%<number%>
Width=%<number%>
WordSpace=%<number%>
Mapping=%<xetex-only feature%>
Renderer=#Node,Base,Harfbuzz,OpenType,AAT,Graphite
%fontspecfeature
#endkeyvals

\begin{persian}
\end{persian}
\begin{persian*}
\end{persian*}
\begin{persianitems}
\end{persianitems}
\begin{parsiitems}#*
\end{parsiitems}#*

\Abjadnumeral{number}
\abjadnumeral{number}
\Abjad{counter}
\abjad{counter}
\adadinumeral{number}
\adadi{counter}
\harfinumeral{number}
\harfi{counter}
\LatinAlphs#*
\PersianAlphs#*
\persiansffamily
\persianttdefault#*
\persianttfamily
\tartibinumeral{number}
\tartibi{counter}
\textpersiansf{text}
\textpersiantt{text}
\iranicdefault#*
\navardefault#*
\pookdefault#*
\sayehdefault#*
\iranicfamily
\navarfamily
\pookfamily
\sayehfamily
\textiranic{text}
\textnavar{text}
\textpook{text}
\textsayeh{text}
\DefaultMathDigits
\PersianMathDigits
\AutoMathDigits
\XePersian#*
\xepersianversion#*
\xepersiandate#*
\prq
\plq
\persianfont
\persianyear
\persianmonth
\persianday
\shahyear
\persiantoday
\shahtoday
