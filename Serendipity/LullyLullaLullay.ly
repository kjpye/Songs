\version "2.27.6"

\include "../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Lully, Lulla, Lullay"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Philip WJ Stopford"
%  arranger    = "arranger"
%  opus        = "opus"

  poet        = "Traditional"
%  meter       = "meter"
%  piece       = "piece"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

global = {
  \key aes \major
  \time 3/4
  \partial 4
}

TempoTrack = {
  \tempo 4=120
  \set Score.tempoHideNote = ##t
  s4
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "3a" } s4 s2.*4
  \textMark \markup { \box "3b" }    s2.*5
  \textMark \markup { \box "4a" }    s2.*5
  \textMark \markup { \box "4b" }    s2.*5
  \textMark \markup { \box "4c" }    s2.*5
  \textMark \markup { \box "5a" }    s2.*5
  \textMark \markup { \box "5b" }    s2.*5
  \textMark \markup { \box "5c" }    s2.*5
  \textMark \markup { \box "6a" }    s2.*5
  \textMark \markup { \box "6b" }    s2.*5
  \textMark \markup { \box "6c" }    s2.*5
  \textMark \markup { \box "7a" }    s2.*5
  \textMark \markup { \box "7b" }    s2.*5
  \textMark \markup { \box "7c" }    s2.*5
  \textMark \markup { \box "8a" }    s2.*5
  \textMark \markup { \box "8b" }    s2.*5
  \textMark \markup { \box "8c" }    s2.*5
  \textMark \markup { \box "9a" }    s2.*5
  \textMark \markup { \box "9b" }    s2.*5
  \textMark \markup { \box "9c" }    s2.*5
  \textMark \markup { \box "10a" }   s2.*5
  \textMark \markup { \box "10b" }   s2.*5
  \textMark \markup { \box "11a" }   s2.*5
  \textMark \markup { \box "11b" }   s2.*5
}

dynamicsSolo = {
  \override DynamicTextSpanner.style = #'none
}

solo = \relative {
  \global
  r4 | R2.*99 |
  r4 c''4(ees) | aes2.~ | 4 g(ees) | c2. | r4 c(ees) | % 10a
  aes2.~ | 4 g(ees) | c2. | r4 c(ees) | aes2.~ |
  aes4 g(ees) | c2. | r4 des(c) | aes2 bes4 | g2 aes4 | % 11a
  aes2.~ | 4 r r | R2.*3 |
}

wordsSolo = \lyricmode {
  By, __ by, __ lul -- ly.
  By, __ by, __ lul -- lay.
  By, __ by, __ lul -- ly.
  By, __ by, lul -- ly, lul -- lay. __
}

wordsSoloMidi = \lyricmode {
  "By, "  "by, "  lul "ly. "
  "\nBy, "  "by, "  lul "lay. "
  "\nBy, "  "by, "  lul "ly. "
  "\nBy, "  "by, " lul "ly, " lul "lay. " 
}

dynamicsWomen = {
  \override DynamicTextSpanner.style = #'none
  s4\p | s2.*3 | s2 s4\mp
}

soprano = \relative {
  \global
  aes'4 | 2 bes4 | g2 aes4 | 2 bes4 | g2 aes4 |
  aes2 bes4 | g2 aes4 | aes(ees') c | bes2 aes4 | 2 bes4 |
  g2 aes4 | 2.~ | 4 r aes | 2 bes4 | g2 aes4 | % 4a
  g8(aes ees'4) c | bes2 aes4 | 2 bes4 | g2 aes4 | 2.~ |
  aes2 r4 | c4 4 4 | ees2 c4 | bes2 aes4 | c2 r4 |
  aes4 c des | bes2 aes4 | 2.~ | 4 r aes | ees'2 c4 | % 5a
  bes2 aes4 | 4(ees') c | f,2 r4 | f g aes | aes(g) aes |
  aes2.~ | 4 r aes | 2 bes4 | g2 aes4 | 4(ees') c |
  bes2 aes4 | 2 bes4 | g2 aes4 | 2.~ | 4 r aes | % 6a
  aes2 bes4 | g2 aes4 g8(aes ees'4) c | bes2 aes4 | 2 bes4 |
  bes2 aes4 | 2.~ | 2 r4 | c c c | ees2 c4 |
  bes2 aes4 | c2 r4 | aes c des | bes2 aes4 | 2.~ | % 7a
  aes4 r aes | ees'2 c4 | bes2 aes4 | aes(ees') c | f,2 r4 |
  f4 g aes | aes(g) aes | 2.~ | 4 r aes | 2 bes4 |
  g2 aes4 | aes(ees') c | bes2 aes4 | 2 bes4 | g2 aes4 | % 8a
  aes2.~ | 4 r aes | 2 bes4 | g2 aes4 | g8(aes ees'4) c |
  bes2 aes4 | 2 bes4 | g2 aes4 | 2.~ | 2 r4 |
  c4 c c | ees2 c4 | bes2 aes4 | c2 r4 | aes c des | % 9a
  bes2 aes4  | 2.~ | 4 r aes | ees'2 c4 | bes g aes |
  aes4(ees') c | f,2 r4 | f g aes | 4(g) aes | 2.~ |
  aes4 r aes | 2 bes4 | g2 aes4 | 4(ees') c | bes2 aes4 | % 10a
  aes2 bes4 | g2 aes4 | 2.~ | 4 r aes | 2 bes4 |
  g2 aes4 | g8(aes ees'4) c | bes2 aes4 | 2 bes4 | g2 aes4 | % 11a
  aes2.~4 r aes | 2 bes4 | g2^\markup\italic rit. aes4 | 2. |
  \bar "|."
}

wordsSopAbove = \lyricmode {
  \repeat unfold 26 \skip 1
  Thou lit -- tle ti -- ny Child.
  \repeat unfold 50 \skip 1
  Thou lit -- tle ti -- ny Child.
  \repeat unfold 50 \skip 1
  Thou lit -- tle ti -- ny Child.
}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
  s4 | s2.*3 | s2 s4\mp |
}

alto = \relative {
  \global
  \apart r4 | R2.*3 | r4 r \auto ees'4 |
  f2 4 | 2 4 | aes2 4 | ees2 c4 | f2 4 |
  f2 g4 | aes2(g4 | f) r ees | f2 4 | 4(ees) 4 | % 4a
  ees4(aes) 4 | ees2 c4 | f2 4 | f(ees) g | aes2(g4 |
  f2) r4 | aes g f | g2 4 | 2 4 | aes2 r4 |
  ees4 4 4 | g2 4 | aes2(g4 | f) r f | 2 4 | % 5a
  g2 4 | ees2 4 | f2 r4 | f f f | g2 4 |
  aes2(g4 | f) r ees | f2 4 | 2 4 | aes2 4 |
  ees2 c4 | f2 4 | 2 g4 | aes2(g4 | f) r ees | % 6a
  f2 4 | f(ees) 4 | 4(aes) 4 | ees2 c4 | f2 4 |
  f4(ees) g | aes2(g4 | 2) r4 | aes g f | g2 4 |
  g2 4 | aes2 r4 | f f f | g2 4 | aes2(g4 | % 7a
  f4) r f | 2 4 | g2 4 | ees2 4 | f2 r4 |
  f4 f f | g2 4 | aes2(g4 | f) r ees | f2 4 |
  f2 4 | aes2 4 | ees2 c4 | f2 4 | 2 g4 | % 8a
  aes2(g4 | f) r ees | f2 4 | f(ees) 4 | 4(aes) 4 |
  ees2 c4 | f2 4 | f(ees) g | aes2(g4 | f2) r4 |
  aes4 g f | g2 4 | 2 4 | aes2 r4 | f f f | % 9a
  g2 4 | aes2(g4 | f) r f | 2 4 | g g g |
  ees2 4 | f2 r4 | f f f | g2 4 | aes2(g4 |
  f4) r ees | f2 4 | 2 4 | aes2 4 | ees2 c4 | % 10a
  f2 4 | 2 g4 | aes2(g4 | f) r ees | f2 4 |
  f4(ees) 4 | 4(aes) 4 | ees2 c4 | f2 4 | f(ees) g | % 11a
  aes2(g4 | f) r c | f2 4 | f(ees) des | c2. |
}

words = \lyricmode {
  Lul -- ly, lul -- la,    lul -- ly, lul -- la,
  Lul -- ly, lul -- la, Lul -- ly, __
  lul -- la, By, by, lul -- ly, lul -- lay. __
  Lul -- ly, lul -- la, __ \set associatedVoice = alto lul -- ly, __
  lul -- la, By, by, __ lul -- ly, __ lul -- lay, __
  O sis -- ters too how may we do
  for to pre -- serve this day? __
  This poor young -- ling for whom we sing
  By, by, lul -- ly, __ lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, lul -- la,
  By, by, lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, __ lul -- la,
  By, by, __ lul -- ly, __ lul -- lay. __
  Her -- od, the king, in his rag -- ing,
  charg -- ed he hath this day. __
  His men of might in his __ own sight
  all young chil -- dren __ to slay. __
  Lul -- ly, lul -- la,
  Lul -- ly, __ lul -- la,
  By, by, lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, __ lu -- la,
  By, by, __ lul -- ly, __ lul -- lay. __
  That woe is me, poor Child for Thee,
  and ev -- er morn and day. __
  For Thy part -- ing nei -- ther say __ nor sing,
  By, by, lul -- ly, __ lul -- lay. __
  Lul -- ly, lul -- la,
  Lul -- ly, __ lul -- la,
  By, by, __ lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __
  Lul -- ly, __ lul -- lay,
  By, by, __ lul -- ly, __ lul -- lay. __
  By, by, __ lul -- ly, __ lul -- lay.
}

wordsSep = \lyricmode {
  Lul -- ly, lul -- la, Lul -- ly, __
  lul -- la, By, by, lul -- ly, lul -- lay. __
  Lul -- ly, lul -- la, __ lul -- ly, __
  lul -- la, By, by, __ lul -- ly, __ lul -- lay, __
  O sis -- ters too how may we do
  for to pre -- serve this day? __
  This poor young -- ling for whom we sing
  By, by, lul -- ly, __ lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, lul -- la,
  By, by, lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, __ lul -- la,
  By, by, __ lul -- ly, __ lul -- lay. __
  Her -- od, the king, in his rag -- ing,
  charg -- ed he hath this day. __
  His men of might in his __ own sight
  all young chil -- dren __ to slay. __
  Lul -- ly, lul -- la,
  Lul -- ly, __ lul -- la,
  By, by, lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, __ lu -- la,
  By, by, __ lul -- ly, __ lul -- lay. __
  That woe is me, poor Child for Thee,
  and ev -- er morn and day. __
  For Thy part -- ing nei -- ther say __ nor sing,
  By, by, lul -- ly, __ lul -- lay. __
  Lul -- ly, lul -- la,
  Lul -- ly, __ lul -- la,
  By, by, __ lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __
  Lul -- ly, __ lul -- lay,
  By, by, __ lul -- ly, __ lul -- lay. __
  By, by, __ lul -- ly, __ lul -- lay.
}

wordsMidi = \lyricmode {
  "Lul" "ly, " lul "la, " Lul "ly, " 
  "\nlul" "la, " "By, " "by, " lul "ly, " lul "lay. " 
  "\nLul" "ly, " lul "la, "  lul "ly, " 
  "\nlul" "la, " "By, " "by, "  lul "ly, "  lul "lay, " 
  "\nO " sis "ters " "too " "how " "may " "we " "do "
  "\nfor " "to " pre "serve " "this " "day? " 
  "\nThis " "poor " young "ling " "for " "whom " "we " "sing "
  "\nBy, " "by, " lul "ly, "  lul "lay. " 
  "\nLul" "ly, "  lul "la, "  lul "ly, " lul "la, "
  "\nBy, " "by, " lul "ly, " lul "lay. " 
  "\nLul" "ly, "  lul "la, "  lul "ly, "  lul "la, "
  "\nBy, " "by, "  lul "ly, "  lul "lay. " 
  "\nHer" "od, " "the " "king, " "in " "his " rag "ing, "
  "\ncharg" "ed " "he " "hath " "this " "day. " 
  "\nHis " "men " "of " "might " "in " "his "  "own " "sight "
  "\nall " "young " chil "dren "  "to " "slay. " 
  "\nLul" "ly, " lul "la, "
  "\nLul" "ly, "  lul "la, "
  "\nBy, " "by, " lul "ly, " lul "lay. " 
  "\nLul" "ly, "  lul "la, "  lul "ly, "  lu "la, "
  "\nBy, " "by, "  lul "ly, "  lul "lay. " 
  "\nThat " "woe " "is " "me, " "poor " "Child " "for " "Thee, "
  "\nand " ev "er " "morn " "and " "day. " 
  "\nFor " "Thy " part "ing " nei "ther " "say "  "nor " "sing, "
  "\nBy, " "by, " lul "ly, "  lul "lay. " 
  "\nLul" "ly, " lul "la, "
  "\nLul" "ly, "  lul "la, "
  "\nBy, " "by, "  lul "ly, " lul "lay. " 
  "\nLul" "ly, "  lul "la, " 
  "\nLul" "ly, "  lul "lay, "
  "\nBy, " "by, "  lul "ly, "  lul "lay. " 
  "\nBy, " "by, "  lul "ly, "  lul "lay. "
}

wordsSopSingle = \lyricmode {
  Lul -- ly, lul -- la,    lul -- ly, lul -- la,
  Lul -- ly, lul -- la, Lul -- ly, __
  lul -- la, By, by, lul -- ly, lul -- lay. __
  Lul -- ly, lul -- la, __
  Thou lit -- tle ti -- ny Child.
  lul -- ly, __ lul -- lay, __
  O sis -- ters too how may we do
  for to pre -- serve this day? __
  This poor young -- ling for whom we sing
  By, by, lul -- ly, __ lul -- lay. __
  Lul -- ly, __ lul -- la, __ lul -- ly, lul -- la,
  By, by, lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __
  Thou lit -- tle ti -- ny Child.
  lul -- ly, __ lul -- lay. __
  Her -- od, the king, in his rag -- ing,
  charg -- ed he hath this day. __
  His men of might in his __ own sight
  all young chil -- dren __ to slay. __
  Lul -- ly, lul -- la,
  Lul -- ly, __ lul -- la,
  By, by, lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __
  Thou lit -- tle ti -- ny Child.
  lul -- ly, __ lul -- lay. __
  That woe is me, poor Child for Thee,
  and ev -- er morn and day. __
  For Thy part -- ing nei -- ther say __ nor sing,
  By, by, lul -- ly, __ lul -- lay. __
  Lul -- ly, lul -- la,
  Lul -- ly, __ lul -- la,
  By, by, __ lul -- ly, lul -- lay. __
  Lul -- ly, __ lul -- la, __
  Lul -- ly, __ lul -- lay,
  By, by, __ lul -- ly, __ lul -- lay. __
  By, by, __ lul -- ly, __ lul -- lay.
}

wordsSopMidi = \lyricmode {
  "Lul" "ly, " lul "la, "    lul "ly, " lul "la, "
  "\nLul" "ly, " lul "la, " Lul "ly, " 
  "\nlul" "la, " "By, " "by, " lul "ly, " lul "lay. " 
  "\nLul" "ly, " lul "la, " 
  "\nThou " lit "tle " ti "ny " "Child. "
  "\nlul" "ly, "  lul "lay, " 
  "\nO " sis "ters " "too " "how " "may " "we " "do "
  "\nfor " "to " pre "serve " "this " "day? " 
  "\nThis " "poor " young "ling " "for " "whom " "we " "sing "
  "\nBy, " "by, " lul "ly, "  lul "lay. " 
  "\nLul" "ly, "  lul "la, "  lul "ly, " lul "la, "
  "\nBy, " "by, " lul "ly, " lul "lay. " 
  "\nLul" "ly, "  lul "la, " 
  "\nThou " lit "tle " ti "ny " "Child. "
  "\nlul" "ly, "  lul "lay. " 
  "\nHer" "od, " "the " "king, " "in " "his " rag "ing, "
  "\ncharg" "ed " "he " "hath " "this " "day. " 
  "\nHis " "men " "of " "might " "in " "his "  "own " "sight "
  "\nall " "young " chil "dren "  "to " "slay. " 
  "\nLul" "ly, " lul "la, "
  "\nLul" "ly, "  lul "la, "
  "\nBy, " "by, " lul "ly, " lul "lay. " 
  "\nLul" "ly, "  lul "la, " 
  "\nThou " lit "tle " ti "ny " "Child. "
  "\nlul" "ly, "  lul "lay. " 
  "\nThat " "woe " "is " "me, " "poor " "Child " "for " "Thee, "
  "\nand " ev "er " "morn " "and " "day. " 
  "\nFor " "Thy " part "ing " nei "ther " "say "  "nor " "sing, "
  "\nBy, " "by, " lul "ly, "  lul "lay. " 
  "\nLul" "ly, " lul "la, "
  "\nLul" "ly, "  lul "la, "
  "\nBy, " "by, "  lul "ly, " lul "lay. " 
  "\nLul" "ly, "  lul "la, " 
  "\nLul" "ly, "  lul "lay, "
  "\nBy, " "by, "  lul "ly, "  lul "lay. " 
  "\nBy, " "by, "  lul "ly, "  lul "lay. "
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
}

tenor = \relative {
  \global
  r4 | R2.*3 | r4 r aes |
  aes2 4 | bes2 4 | c2 4 | g2 f4 | aes2 4 |
  bes2 4 | c2(bes4 | aes) r aes | 4(g) aes | bes2 4 | % 4a
  c2 4 | g2 f4 | c'(bes) aes | bes2 4 | c2(bes4 |
  aes2) r4 | c bes aes | bes2 4 | ees2 4 | c2 r4 |
  aes4 4 4 | bes2 4 | c2(bes4 | aes) r aes | 2 4 | % 5a
  bes2 4 | aes2 4 | 2 r4 | 4 4 4 | bes2 4 |
  c2(bes4 | aes) r aes | 2 4 | bes2 4 | c2 4 |
  g2 f4 | aes2 4 | bes2 4 | c2(bes4 | aes) r aes | % 6a
  aes4(g) aes | bes2 4 | c2 4 | g2 f4 | c'(bes) aes |
  bes2 4 | c2(bes4 | aes2) r4 | c bes aes | bes2 4 |
  ees2 4 | c2 r4 | aes4 4 4 | bes2 4 | c2(bes4 | % 7a
  aes4) r aes | 2 4 | bes2 4 | aes2 4 | 2 r4 |
  aes4 4 4 | bes2 4 | c2(bes4 | aes) r aes | 2 4 |
  bes2 4 | c2 4 | g2 f4 | aes2 4 | bes2 4 | % 8a
  c2(bes4 | aes) r aes | 4(g) aes | bes2 4 | c2 4 |
  g2 f4 | c'(bes) aes | bes2 4 | c2(bes4 | aes2) r4 |
  c4 bes aes | bes2 4 | ees2 4 | c2 r4 | aes4 4 4 | % 9a
  bes2 4 | c2(bes4 | aes) r aes | 2 4 | bes4 4 4 |
  aes2 4 | 2 r4 | 4 4 4 | bes2 4 | c2(bes4 |
  aes4) r aes | 2 4 | bes2 4 | c2 4 | g2 f4 | % 10a
  aes2 4 | bes2 4 | c2(bes4 | aes) r aes | 4(g) aes |
  bes2 4 | 2 4 | g2 f4 | c'(bes) aes | bes2 4 |
  c2(bes4 | aes) r f | c'(bes) aes | bes2^\markup\italic rit. 4 | ees,2. |
}

wordsTenor = \lyricmode {
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
}

bass = \relative {
  \global
  r4 | R2.*3 | r4 r c |
  des2 4 | ees2 4 | f2 4 | 2 4 | des2 4 |
  ees2 4 | f2.~ | 4 r c | des2 4 | ees2 4 | % 4a
  f2 4 | 2 4 | des2 4 | ees2 4 | f2.~ |
  f2 r4 | 4 4 4 | 2 4 | 2 4 | 2 r4 |
  des4 4 4 | ees2 4 | f2.~ | 4 r f | des2 4 | % 5a
  ees2 4 | c2 4 | fes2 r4 | 4 4 4 | ees2 4 |
  f2.~ | 4 r c | des2 4 | ees2 4 | f2 4 |
  f2 4 | des2 4 | ees2 4 | f2.~ | 4 r c | % 6a
  des2 4 | ees2 4 | f2 4 | 2 4 | des2 4 |
  ees2 4 | f2.~ | 2 r4 | 4 4 4 | 2 4 |
  f2 4 | 2 r4 | des4 4 4 | ees2 4 | f2.~ | % 7a
  f4 r f | des2 4 | ees2 4 |c 2 4 | des2 r4 |
  des4 4 4 | ees2 4 | f2.~ | 4 r c | des2 4 |
  ees2 4 | f2 4 | 2 4 | des2 4 | ees2 4 | % 8a
  f2.~ | 4 r c | des2 4 | ees2 4 | f2 4 |
  f2 4 | des2 4 | ees2 4 | f2.~ | 2 r4 |
  f4 4 4 | 2 4 | 2 4 | 2 r4 | des4 4 4 | % 9a
  ees2 4 | f2.~ | 4 r f | des2 4 | ees4 4 4 |
  c2 4 | des2 r4 | 4 4 4 | ees2 4 | f2.~ |
  f4 r c | des2 4 | ees2 4 | f2 4 | 2 4 | % 10a
  des2 4 | ees2 4 | f2.~ | 4 r c | des2 4 |
  ees2 4 | f2 4 | 2 4 | des2 4 | ees2 4 | % 11a
  f2.~ | 4 r f | des2 4 | ees2 4 | aes,2. |
}

wordsBass = \lyricmode {
}

pianoRHone = \relative {
  \global
}

pianoRHtwo = \relative {
  \global
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
}

pianoLHone = \relative {
  \global
}

pianoLHtwo = \relative {
  \global
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics \wordsSolo
        >>
        \new ChoirStaff <<
                                % Joint soprano/alto staff
          \new Staff = women \with {
            instrumentName = #"Soprano/Alto"
            shortInstrumentName = #"SA"
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = women} \dynamicsWomen
            \new Voice \partCombine \soprano \alto
            \new NullVoice = alto \alto
            \new NullVoice = soprano \soprano
            \addlyrics \words
            \new Lyrics \with {alignAboveContext = "women"} \lyricsto soprano \wordsSopAbove
          >>
                                % Joint tenor/bass staff
          \new Staff = men \with {
            instrumentName = #"Tenor/Bass"
            shortInstrumentName = #"TB"
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \partCombine \tenor \bass
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
%            \new Voice \pianoRHone
%            \new Voice \pianoRHtwo
            \new Voice \partCombine \soprano \alto
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
%            \new Voice \pianoLHone
%            \new Voice \pianoLHtwo
            \new Voice \partCombine \tenor \bass
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single-noacc
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics \wordsSolo
        >>
        \new ChoirStaff <<
                                % Joint soprano/alto staff
          \new Staff = women \with {
            instrumentName = #"Soprano/Alto"
            shortInstrumentName = #"SA"
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = women} \dynamicsWomen
            \new Voice \partCombine \soprano \alto
            \new NullVoice = alto \alto
            \new NullVoice = soprano \soprano
            \addlyrics \words
            \new Lyrics \with {alignAboveContext = "women"} \lyricsto soprano \wordsSopAbove
          >>
                                % Joint tenor/bass staff
          \new Staff = men \with {
            instrumentName = #"Tenor/Bass"
            shortInstrumentName = #"TB"
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \partCombine \tenor \bass
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single-sep
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics \wordsSolo
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
            \new Voice \soprano
            \addlyrics \wordsSopSingle
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
            \new Voice \alto
            \addlyrics \wordsSep
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics \wordsSep
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \bass
            \addlyrics \wordsSep
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single-sop
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics \wordsSolo
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
            \new Voice \soprano
            \addlyrics \wordsSopSingle
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
            \new Voice \alto
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \bass
            \addlyrics {\tiny \wordsSep}
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single-alto
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \magnifyStaff #4/7
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics {\tiny \wordsSolo}
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
            \new Voice \soprano
            \addlyrics {\tiny \wordsSopSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
            \new Voice \alto
            \addlyrics \wordsSep
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \bass
            \addlyrics {\tiny \wordsSep}
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single-tenor
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \magnifyStaff #4/7
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics {\tiny \wordsSolo}
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
            \new Voice \soprano
            \addlyrics {\tiny \wordsSopSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
            \new Voice \alto
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics \wordsSep
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \bass
            \addlyrics {\tiny \wordsSep}
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single-bass
%    top-margin = 0
%    left-margin = 7
%    right-margin = 1
%    paper-width = 190\mm
%    page-breaking = #ly:one-page-breaking
%    system-system-spacing.basic-distance = #15
%    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \magnifyStaff #4/7
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics {\tiny \wordsSolo}
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
            \new Voice \soprano
            \addlyrics {\tiny \wordsSopSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
            \new Voice \alto
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \bass
            \addlyrics \wordsSep
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = singlepage-sop
    top-margin = 0
    left-margin = 7
    right-margin = 1
    paper-width = 190\mm
    page-breaking = #ly:one-page-breaking
    system-system-spacing.basic-distance = #15
    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics \wordsSolo
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
            \new Voice \soprano
            \addlyrics \wordsSopSingle
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
            \new Voice \alto
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \bass
            \addlyrics {\tiny \wordsSep}
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = singlepage-alto
    top-margin = 0
    left-margin = 7
    right-margin = 1
    paper-width = 190\mm
    page-breaking = #ly:one-page-breaking
    system-system-spacing.basic-distance = #15
    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \magnifyStaff #4/7
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics {\tiny \wordsSolo}
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
            \new Voice \soprano
            \addlyrics {\tiny \wordsSopSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
            \new Voice \alto
            \addlyrics \wordsSep
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \bass
            \addlyrics {\tiny \wordsSep}
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = singlepage-tenor
    top-margin = 0
    left-margin = 7
    right-margin = 1
    paper-width = 190\mm
    page-breaking = #ly:one-page-breaking
    system-system-spacing.basic-distance = #15
    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \magnifyStaff #4/7
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics {\tiny \wordsSolo}
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
            \new Voice \soprano
            \addlyrics {\tiny \wordsSopSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
            \new Voice \alto
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics \wordsSep
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \bass
            \addlyrics {\tiny \wordsSep}
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = singlepage-bass
    top-margin = 0
    left-margin = 7
    right-margin = 1
    paper-width = 190\mm
    page-breaking = #ly:one-page-breaking
    system-system-spacing.basic-distance = #15
    system-separator-markup = \slashSeparator
  }
  \score {
%   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \magnifyStaff #4/7
          \new Voice \solo
          \new NullVoice \solo
          \addlyrics {\tiny \wordsSolo}
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
            \new Voice \soprano
            \addlyrics {\tiny \wordsSopSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
            \new Voice \alto
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Voice \tenor
            \addlyrics {\tiny \wordsSep}
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \bass
            \addlyrics \wordsSep
          >>
        >>
      >>
    >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context {
        \Score
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context {
        \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context {
        \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context {
        \Voice
%        \consists Ambitus_engraver
      }
    }
  }
}

\book {
  \paper {
    output-suffix = midi-sop
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
%          \addlyrics \wordsSoloMidi
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
            \new Voice \soprano
            \addlyrics \wordsSopMidi
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
            \new Voice \alto
%            \addlyrics \wordsMidi
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Voice \tenor
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \bass
          >>
        >>
      >>
    >>
    \midi {
      \context {
        \Staff
        \consists "Dynamic_performer"
      }
      \context {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
}

\book {
  \paper {
    output-suffix = midi
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new Staff = solo \with {
          shortInstrumentName = "Solo"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \solo
          \new NullVoice \solo
%          \addlyrics \wordsSoloMidi
        >>
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano \with {
            instrumentName = Soprano
            shortInstrumentName = S
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
            \new Voice \soprano
%            \addlyrics \wordsSopMidi
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = Alto
            shortInstrumentName = A
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
            \new Voice \alto
            \addlyrics \wordsMidi
          >>
                                % Single Tenor staff
          \new Staff = tenor \with {
            instrumentName = Tenor
            shortInstrumentName = T
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Voice \tenor
          >>
                                % Single Bass staff
          \new Staff = bass \with {
            instrumentName = Bass
            shortInstrumentName = B
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \bass
          >>
        >>
      >>
    >>
    \midi {
      \context {
        \Staff
        \consists "Dynamic_performer"
      }
      \context {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
}
