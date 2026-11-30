# babelbidi package
# Matthew Bertucci 2026/11/29 for v1.3.0

#include:iftex
#include:xkeyval
#include:babel
#include:etoolbox
#include:babelbidi-logos

#keyvals:\usepackage/babelbidi#c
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

#ifOption:extrafootnotefeatures
\eightcolumnfootnotes
\eightcolumnfootnotes*
\fivecolumnfootnotes
\fivecolumnfootnotes*
\fourcolumnfootnotes
\fourcolumnfootnotes*
\ninecolumnfootnotes
\ninecolumnfootnotes*
\normalfootnotes
\normalfootnotes*
\paragraphfootnotes
\paragraphfootnotes*
\sevencolumnfootnotes
\sevencolumnfootnotes*
\sixcolumnfootnotes
\sixcolumnfootnotes*
\tencolumnfootnotes
\tencolumnfootnotes*
\threecolumnfootnotes
\threecolumnfootnotes*
\twocolumnfootnotes
\twocolumnfootnotes*
#endif
#ifOption:extrafootnotefeatures=on
\eightcolumnfootnotes
\eightcolumnfootnotes*
\fivecolumnfootnotes
\fivecolumnfootnotes*
\fourcolumnfootnotes
\fourcolumnfootnotes*
\ninecolumnfootnotes
\ninecolumnfootnotes*
\normalfootnotes
\normalfootnotes*
\paragraphfootnotes
\paragraphfootnotes*
\sevencolumnfootnotes
\sevencolumnfootnotes*
\sixcolumnfootnotes
\sixcolumnfootnotes*
\tencolumnfootnotes
\tencolumnfootnotes*
\threecolumnfootnotes
\threecolumnfootnotes*
\twocolumnfootnotes
\twocolumnfootnotes*
#endif

\begin{latinverbatim*}#V
\begin{latinverbatim}#V
\begin{latin}
\begin{latin*}
\begin{latinitems}
\begin{LTRbibitems}
\begin{LTRitems}
\begin{LTR}
\begin{LTR*}
\begin{RTLbibitems}
\begin{RTLcases}#\tabular
\begin{RTLitems}
\begin{RTL}
\begin{RTL*}
\end{latinverbatim*}
\end{latinverbatim}
\end{latin}
\end{latin*}
\end{latinitems}
\end{LTRbibitems}
\end{LTRitems}
\end{LTR}
\end{LTR*}
\end{RTLbibitems}
\end{RTLcases}
\end{RTLitems}
\end{RTL}
\end{RTL*}

\autofootnoterule
\bidillap{text}
\bidirlap{text}
\debugfootnotedirection
\eqcommand{alias}{original}
\eqenvironment{envname}{original}#N
\EqEnvironment{envname}{original}#N
\fontfallback{language}{list of languages}
\footnoterulewidth#L
\hboxL#*
\hboxR#*
\Latincite[note%text]{bibid}#C
\Latincite{bibid}#C
\latinfont
\latintoday
\latinttfamily
\latinverb*{verbatimSymbol}#S
\latinverb*|%<code%>|
\latinverb{verbatimSymbol}#S
\latinverb|%<code%>|
\leftfootnoterule
\LRE{text}
\LRfootnoterule
\lr{text}
\LR{text}#*
\LTRdblcol
\LTRfootnote[number]{text}
\LTRfootnotetext[num]{text}
\LTRfootnotetext{text}
\LTRfootnote{text}
\LTRmarginpar[left text%text]{right text%text}
\LTRmarginpar{right text%text}
\LTRthanks{text}
\makezwnjletter
\rightfootnoterule
\RLE{text}
\RLfootnoterule
\rl{text}
\RL{text}#*
\RTLdblcol
\RTLfootnote[number]{text}
\RTLfootnotetext[num]{text}
\RTLfootnotetext{text}
\RTLfootnote{text}
\RTLmarginpar[left text%text]{right text%text}
\RTLmarginpar{right text%text}
\RTLthanks{text}
\SepMark{separator}
\setdefaultbibitems
\setdefaultmarginpar
\setfootnoteLR
\setfootnoteRL
\setLR#*
\setLTR
\setLTRbibitems
\setLTRmarginpar
\setRL#*
\setRTL
\setRTLbibitems
\setRTLmain
\setRTLmarginpar
\SplitFootnoteRule
\textwidthfootnoterule
\TeXXeTOff#*
\TeXXeTOn#*
\twocolumnstableofcontents
\unsetfootnoteLR
\unsetfootnoteRL
\unsetLR#*
\unsetLTR
\unsetRL#*
\unsetRTL
\vboxL#*
\vboxR#*
\vtopL#*
\vtopR#*

\deflatinfont{command}[font features%keyvals]{font}#d
\deflatinfont{command}{font}#d
\setlatinmonofont[font features%keyvals]{font}
\setlatinmonofont{font}
\setlatinsansfont[font features%keyvals]{font}
\setlatinsansfont{font}
\setlatintextfont[font features%keyvals]{font}
\setlatintextfont{font}
\settextfont[font features%keyvals]{font}
\settextfont{font}

#keyvals:\deflatinfont,\setlatinmonofont,\setlatinsansfont,\setlatintextfont,\settextfont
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
