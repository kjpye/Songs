\version "2.27.6"

\include "../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "What sweeter music"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "John Rutter"
%  arranger    = "arranger"
%  opus        = "opus"

  poet        = "Robert Herrick (1591­-1674)"
%  meter       = "meter"
%  piece       = "piece"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

global = {
  \key ges \major
  \time 3/4
}

TempoTrack = {
  \tempo "Andante tranquillo" 4=66
  \set Score.tempoHideNote = ##t
  s2.*12 | % 2
  s2.*3 | s4. \tempo "poco meno mosso" 4=64 s4. | % 3a
  s2. s4. \tempo "poco rit." 4=62 s | s2. | \tempo 4=31 s4. \tempo "a tempo" 4=66 s |
  s2.*4 |
  s2.*11 | \tempo 4=33 s4. \tempo 4=66 s | % 4
  s2.*13 | s4 \tempo 4=33 s4. \tempo 4=66 s8 | s2. | s1 |
  s2.*4 | s1 | s2.*2 |
  s2.*7 | % 7
  s2. | s4 \tempo "poco rit" 4=62 s2 | \tempo 4=31 s2 \tempo 4=62 s8 \tempo "poco meno mosso" 4=60 s4. | % 8a
  s1 | s2 \tempo "rit." 4=56 s2 | \tempo "a tempo" 4=66 s2.*2 | \tempo 4=33 s2. |
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "2a" } s2.*4
  \textMark \markup { \box "2b" } s2.*4
  \textMark \markup { \box "2c" } s2.*4
  \textMark \markup { \box "3a" } s2.*4
  \textMark \markup { \box "3b" } s2.*4
  \textMark \markup { \box "3c" } s2.*4
  \textMark \markup { \box "4a" } s2.*4
  \textMark \markup { \box "4b" } s2.*4
  \textMark \markup { \box "4c" } s2.*4
  \textMark \markup { \box "5a" } s2.*4
  \textMark \markup { \box "5b" } s2.*4
  \textMark \markup { \box "5c" } s2.*4
  \textMark \markup { \box "5d" } s2.*3 s1
  \textMark \markup { \box "6a" } s2.*4
  \textMark \markup { \box "6b" } s1 s2.*2
  \textMark \markup { \box "7a" } s2.*4
  \textMark \markup { \box "7b" } s2.*3
  \textMark \markup { \box "8a" } s2.*2 s1
  \textMark \markup { \box "8b" } s1*2 s2.*3
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
  s2.*3 | s4. s\omit\p-\markup{\dynamic p \italic "dolce e legato"} |
  s2.*3 | s4. s\< |
  s2.\mp | s4 s2\< | s2.\mf | s2\> s4\mp |
  s2.*12 | % 3
  s2.*4 | % 4a
  s2. | s4. s\mp\< | s2.\mf | s |
  s2. | s4.\> s\mp | s2. | s4.\> s\omit\p-\markup{\dynamic p \italic "molto legato"} |
  s2.*3 | s2 s4\< | % 5a
  s2.\mp | s4. s\< | s2.\mf | s2\> s4\p |
  s2.*7 | s1 |
  s4. s\mp | s2.*3 | s1 | s2.*2| % 6
  s2.*3 | s4. s\omit\pp-\markup{\dynamic pp \italic "molto dolce"} | % 7a
  s2.*3 |
  s4. s\< | s2.\mp | s2\> s8 s4.\p | % 8a
  s1 | s\dim | s2.\pp | s2.*2 |
}

soprano = \relative {
  \global
  R2.*3 | r4 r8 des' ges aes |
  bes4. aes8 des f, | ees2 \tuplet 3/2 {des8(ees) f} | % 2b
  ges4 des ces'8 des | aes4. ges8 \tuplet 3/2 {aes(bes) ces} |
  des4 ges, ees'8 des | bes4. ges8 8. 16 | ges'4. 8 ees8. ces16 | des2 r4 | % 2c
  R2.*4 | % 3a
  R2. | r4 r8 aes8 8 8 | ces4 bes ges8 ees | aes4.\fermata\breathe r8 r4 |
  R2.*4 |
  R2.*4 | % 4a
  R2. | r4 r8^\markup "S. 1" _\markup "S. 2" aes8 <aes ces> <bes des> | % 4b
  <ces ees>4. <ces ges'>8 <des f> <bes des> | <ces ees>4. 8 <bes des> <aes ces> |
  <ges des'>4 <<{\vo bes4 aes8 ges | aes4.} \new Voice {\vt ges8(f) ees ges | 4(fes8)}>> \ov <f aes>8 8 8 | % 4c
  <ees ces'>4 <f bes> ges8 ees | <f aes>4.\fermata des8 ges aes |
  bes4. aes8 des f, | ees2 \tuplet 3/2 {des8 ees f} | % 5a
  ges4 des ces'8 des | aes2 \tuplet 3/2 {8 bes ces} |
  des4 ges,8(f) ees' des | bes4. ges8 8. 16 | ges'4. 8 ees ces | des2 des,4 | % 5b
  f8 aes <ges ces>4 <aes des> | <ges bes>8 <ees ges> <f aes>4. 8 | % 5c
  <ges ces>8 <aes des> <ces ees>4 <ees ges> | <des f>8 <bes des> <ces ees>4 4 |
  <bes des>8 bes <aes ces>4. ces8 | bes ges aes4.\fermata r8 | % 5d
  R2. \time 4/4 | R1 \time 3/4 |
  r4 r8 f8 bes c | d4. c8 f a, | g2 \tuplet 3/2 {f8(g a)} | % 6a
  bes4 f ees'8 f \time 4/4 |
  c8 bes c4. r8 r4 \time 3/4 | R2.*2 | % 6b
  R2.*3 | r4 r8 des, ges aes | % 7a
  bes4. aes8 des f, | ees2 \tuplet 3/2 {des8(ees) f} | ges4 des ces'8 des |
  aes4. ges8 \tuplet 3/2 {aes(bes) ces} | des4 ges, ees'8 des \time 4/4 | % 8a
  ges,2\fermata r8 8 8 8 |
  des'2. ges,4 | ces2 aes4 fes \time 3/4 | ges2~8 r | R2. | R\fermata | % 8b
  \bar "|."
}

wordsSop = \lyricmode {
  What sweet -- er mu -- sic can we bring
  Than __ a ca -- rol, for to sing
  The birth __ of this our heav’n -- ly King?
  A -- wake the voice! A -- wake the string!

  That sees De -- cem -- ber turn’d to May.

  ’Tis he is born, whose quick -- ’ning birth
  Gives life and lu -- stre, pub -- lic mirth, __
  To hea -- ven and the un -- der -- earth.
  We see him come, __ and know him ours, __
  Who, with his sun -- shine and his show’rs,
  Turns all the pa -- tient ground to dlow’rs,
  turns all the pa -- tient ground to flow’rs.
  The dar -- ling of the world is come,
  And fit it is, we find a room
  To wel -- come him, to wel -- come him.

  Which we will give him; and be -- queath __ % 6
  This __ hol -- ly, and this i -- vy wreath,

  What sweet -- er mu -- sic can we bring % 7
  Than __ a ca -- rol, for to sing
  The birth __ of this our heav’n -- ly King, % 8
  the birth of this our hea -- ven -- ly King. __
}

wordsSopMidi = \lyricmode {
  "What " sweet "er " mu "sic " "can " "we " "bring "
  "\nThan "  "a " ca "rol, " "for " "to " "sing "
  "\nThe " "birth "  "of " "this " "our " heav’n "ly " "King? "
  "\nA" "wake " "the " "voice! " A "wake " "the " "string! "

  "\nThat " "sees " De cem "ber " "turn’d " "to " "May. "

  "\n’Tis " "he " "is " "born, " "whose " quick "’ning " "birth "
  "\nGives " "life " "and " lu "stre, " pub "lic " "mirth, " 
  "\nTo " hea "ven " "and " "the " un der "earth. "
  "\nWe " "see " "him " "come, "  "and " "know " "him " "ours, " 
  "\nWho, " "with " "his " sun "shine " "and " "his " "show’rs, "
  "\nTurns " "all " "the " pa "tient " "ground " "to " "dlow’rs, "
  "\nturns " "all " "the " pa "tient " "ground " "to " "flow’rs. "
  "\nThe " dar "ling " "of " "the " "world " "is " "come, "
  "\nAnd " "fit " "it " "is, " "we " "find " "a " "room "
  "\nTo " wel "come " "him, " "to " wel "come " "him. "

  "\nWhich " "we " "will " "give " "him; " "and " be "queath "  % 6
  "\nThis "  hol "ly, " "and " "this " i "vy " "wreath, "

  "\nWhat " sweet "er " mu "sic " "can " "we " "bring " % 7
  "\nThan "  "a " ca "rol, " "for " "to " "sing "
  "\nThe " "birth "  "of " "this " "our " heav’n "ly " "King, " % 8
  "\nthe " "birth " "of " "this " "our " hea ven "ly " "King. " 
}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
  s2.*12 |
  s2.*12 | % 3
  s2.*4 | % 4a
  s2. | s4. s\mp\< | s2.\mf | s |
  s2. | s4.\> s\mp | s2. | s4.\> s\omit\p-\markup{\dynamic p \italic "molto legato"} |
  s2.*3 | s2 s4\< | % 5a
  s2.\mp | s4. s\< | s2.\mf | s2\> s4\p |
  s2.*7 | s1 |
  s4. s\mp | s2.*3 | s1 | s2. | s4. s\mf\< | % 6
  s4.\omit\f-\markup{\italic poco \dynamic f} s\> | s2\mf\> s8 s\p | s2. | s4. s\omit\pp-\markup{\dynamic pp \italic "molto dolce"} | % 7a
  s2.*3 |
  s4. s\< | s2.\mp | s2.\> s4\p | % 8a
  s1 | s\dim | s2.\pp | s2.*2 |
}

alto = \relative {
  \global
  R2.*12 |
  R2.*4 | % 3a
  R2. | r4 r8 aes'8 8 8 | 4 ges des8 ees | f4.\fermata\breathe r8 r4 |
  R2.*4 |
  R2.*4 | % 4a
  R2. | r4. aes8 8 8 | 4 ges8(aes) bes aes | ges4 aes8(ges) f ees |
  des4 ees8(des) ces bes | ces4. 8 8 8 | 4 des ees8 8 | des4.\fermata des8 8 8 |
  des4(ees8) f ges des | des4(ces) \tuplet 3/2 {des8 8 8} | % 5a
  des4 4 ges8 ees | f2 8 ees |
  f4 ges8(f) ees f | ges4. 8 8 f | ees4(f8) ges aes ges | f2 des4 | % 5b
  f8 8 ees4 f | ees8 ces des4. 8 | ees f ges4 ces | bes8 aes ges4 8(aes) |
  bes8 aes fes4. aes8 | ges8 8 4.\fermata r8 | R2. \time 4/4 | R1 \time 3/4 |
  r4 r8 f f f | 4(g8) a bes f | f4(d) c | bes f' ees8 8 \time 4/4 | % 6a
  f8 8 4. r8 r4 \time 3/4 | R2. | r4 r8 des8 8. 16 |
  aes'4. 8 ges f | des2. | R | r4 r8 des ges aes | % 7a
  bes4. aes8 des, f | des2 \tuplet 3/2 {des8(ees) f} | ges4 des ces8 des |
  aes'4. ges8 \tuplet 3/2 {aes4 ges8} | f4 des fes8 8 \time 4/4 | ees2 r4 f( | % 8a
  ees4 f aes ges | fes2. ees4 \time 3/4 | des2~8) r | R2. | R\fermata |
}

wordsAlto = \lyricmode {
  That sees De -- cem -- ber turn’d to May.

  ’Tis he is born, whose quick -- ’ning birth
  Gives __ life and lu -- stre, pub -- lic mirth,
  To hea -- ven and the un -- der -- earth.
  We see him come, __ and know him ours, __
  Who, with his sun -- shine and his show’rs,
  Turns the pa -- tient ground to dlow’rs,
  turns all the pa -- tient ground to flow’rs.
  The dar -- ling of the world is come,
  And fit it is, we find a room
  To __ wel -- come him, to wel -- come him.

  Which we will give him; and be -- queath __ % 6
  This __ hol -- ly, and this i -- vy wreath,

  And Lord of all this re -- vel -- ling. % 7
  What sweet -- er mu -- sic can we bring
  Than __ a ca -- rol, for to sing
  The birth of this our heav’n -- ly King.
  \markup\italic "(Hum)"
}

wordsAltoMidi = \lyricmode {
  "That " "sees " De cem "ber " "turn’d " "to " "May. "

  "\n’Tis " "he " "is " "born, " "whose " quick "’ning " "birth "
  "\nGives "  "life " "and " lu "stre, " pub "lic " "mirth, "
  "\nTo " hea "ven " "and " "the " un der "earth. "
  "\nWe " "see " "him " "come, "  "and " "know " "him " "ours, " 
  "\nWho, " "with " "his " sun "shine " "and " "his " "show’rs, "
  "\nTurns " "the " pa "tient " "ground " "to " "dlow’rs, "
  "\nturns " "all " "the " pa "tient " "ground " "to " "flow’rs. "
  "\nThe " dar "ling " "of " "the " "world " "is " "come, "
  "\nAnd " "fit " "it " "is, " "we " "find " "a " "room "
  "\nTo "  wel "come " "him, " "to " wel "come " "him. "

  "\nWhich " "we " "will " "give " "him; " "and " be "queath "  % 6
  "\nThis "  hol "ly, " "and " "this " i "vy " "wreath, "

  "\nAnd " "Lord " "of " "all " "this " re vel "ling. " % 7
  "\nWhat " sweet "er " mu "sic " "can " "we " "bring "
  "\nThan "  "a " ca "rol, " "for " "to " "sing "
  "\nThe " "birth " "of " "this " "our " heav’n "ly " "King. "
  "(Hum)"
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
  s2.*11 | s2 s4\mp
    s2.*4 | % 3a
  s2.\dim | s4.\p\> s\pp | s2. | s4. s\omit\mp-\markup{\dynamic mp \italic cantabile} |
  s2.*3 | s4. s\< |
  s2.\mf | s4. s\< | s2.\omit\f-\markup{\dynamic f \italic dolce} | s4.\> s\mp | % 4a
  s2.*4 |
  s2.*3 | s4. s\omit\p-\markup{\dynamic p \italic "molto legato"} |
  s2.*3 | s2 s4\< | % 5a
  s2.\mp | s4. s\mp\< | s2.\mf | s2\> s4\pp |
  s2.*2 | s2 s4\parenthesize\pp | s2. |
  s2.*3 | s1\cresc |
  s4.\mf\> s\mp | s2.*3 | s2 s8 s4.\< | s2.\mf | s4. s\< | % 6
  s4.\omit\f-\markup{\italic poco \dynamic f} s\> | s2\mf\> s8 s\p | s2. | s4. s\omit\pp-\markup{\dynamic pp \italic "molto dolce"} | % 7a
  s2.*3 |
  s4. s\< | s2.\mp | s2.\> s4\p | % 8a
  s1 | s\dim | s2.\pp | s2.*2 |
}

tenor = \relative {
  \global
  R2.*4 |
  R2.*4 |
  R2.*3 | r2 \tuplet 3/2 {des8^\markup "unis." f aes} |
  ces4. des8 bes8. ges16 | aes4. 8^\markup "div." ces des | ees4 ges f8 des | ees4. 8 des ces | % 3a
  des4 bes aes8 ges | aes4. 8 8 8 | ces4 des ces8 8 | des4.\fermata\breathe des,8^\markup "unis." ges aes |
  bes4. aes8 des f, | ees2 \tuplet 3/2 {des8 ees f} | % 3c
  ges4 des ces'8 des | aes4. ges8 \tuplet 3/2 {aes bes ces} |
  des4 ges, ees'8 des | bes4. ges8 8. 16 | % 4a
  ges'4.^\markup "div." ges8 ees ces | des4. des,8 f aes |
  ces4. des8 bes ges | aes4. r | R2.*2 | % 4b
  R2.*3 | r4.\fermata des8 ces ces |
  bes4(ces8) 8 bes aes | ges2 \tuplet 3/2 {f8 ges aes} | % 5a
  ges4 aes bes8 ces | des2 8 ces |
  bes4 ees8(des) ces des | ees4. bes8 8. 16 | % 5b
  ces4(des8) ees ces bes | aes2 des4 |
  des4. 8 8 8 | 2 4 | 2 8(ees) | f4(ges) 4 | % 5c
  f4(ees) des8(ces) | des bes ces4.\fermata aes8 | % 5d
  aes bes ces4 ges \time 4/4 | ces8 des ees4 ces ees8 f \time 3/4 |
  <d f>4. d8 ees8 8 | d4(ees8) 8 d c | bes2 a8(g) | f4 c' bes8 g \time 4/4 | % 6a
  a8 g a4.\breathe c8 \tuplet 3/2 {c(des) ees} \time 3/4 | % 6b
  f4 des ges8 f | des4. c8 bes aes |
  des4(c8) bes des c | aes2. | R | r4 r8 des, ges aes | % 7a
  bes4. aes8 des f, | ees2 \tuplet 3/2 {des8(ees) f} | ges4 des ces'8 des |
  aes4. ges8 \tuplet 3/2 {aes(bes) ces} des4 bes aes8 bes \time 4/4 | % 8a
  des4(ces\fermata) r bes~ |
  bes4(aes des2 | 2. ces4 \time 3/4 | bes2~8) r | R2. | R\fermata | % 8b
}

wordsTenor = \lyricmode {
  Dark and dull night, fly hence a -- way,
  And give the ho -- nour to this day
  That sees De -- cem -- ber turn’d to May,
  That sees De -- cem -- ber turn’d to May,
  Why does the chill -- ing win -- ter’s morn
  Smile, like a field be -- set with corn?
  Or smell like a mea -- dow new -- ly shorn
  Thus on the sud -- den? Come and see
  The cause, why things thus fra -- grant be:

  We see him come, __ and know him ours,
  Who, with his sun -- shine and his show’rs,
  Turns the pa -- tient ground to dlow’rs,
  turns all the pa -- tient ground to flow’rs.
  The dar -- ling of the world is come,
  we __ find __ a room __ to __ wel -- come him.
  The no -- bler part of all the house here, 
  is the heart,
  Which we will give him; and be -- queath __ % 6
  This __ hol -- ly, and this i -- vy wreath,
  To do __ him ho -- nour; who’s our King,
  And Lord of all this re -- vel -- ling. % 7
  What sweet -- er mu -- sic can we bring
  Than __ a ca -- rol, for to sing
  The birth of this our heav’n -- ly King.
  \markup\italic "(Hum)"
}

wordsTenorMidi = \lyricmode {
  "Dark " "and " "dull " "night, " "fly " "hence " a "way, "
  "\nAnd " "give " "the " ho "nour " "to " "this " "day "
  "\nThat " "sees " De cem "ber " "turn’d " "to " "May, "
  "\nThat " "sees " De cem "ber " "turn’d " "to " "May, "
  "\nWhy " "does " "the " chill "ing " win "ter’s " "morn "
  "\nSmile, " "like " "a " "field " be "set " "with " "corn? "
  "\nOr " "smell " "like " "a " mea "dow " new "ly " "shorn "
  "\nThus " "on " "the " sud "den? " "Come " "and " "see "
  "\nThe " "cause, " "why " "things " "thus " fra "grant " "be: "

  "\nWe " "see " "him " "come, "  "and " "know " "him " "ours, "
  "\nWho, " "with " "his " sun "shine " "and " "his " "show’rs, "
  "\nTurns " "the " pa "tient " "ground " "to " "dlow’rs, "
  "\nturns " "all " "the " pa "tient " "ground " "to " "flow’rs. "
  "\nThe " dar "ling " "of " "the " "world " "is " "come, "
  "\nwe "  "find "  "a " "room "  "to "  wel "come " "him. "
  "\nThe " no "bler " "part " "of " "all " "the " "house " "here, " 
  "\nis " "the " "heart, "
  "\nWhich " "we " "will " "give " "him; " "and " be "queath "  % 6
  "\nThis "  hol "ly, " "and " "this " i "vy " "wreath, "
  "\nTo " "do "  "him " ho "nour; " "who’s " "our " "King, "
  "\nAnd " "Lord " "of " "all " "this " re vel "ling. " % 7
  "\nWhat " sweet "er " mu "sic " "can " "we " "bring "
  "\nThan "  "a " ca "rol, " "for " "to " "sing "
  "\nThe " "birth " "of " "this " "our " heav’n "ly " "King. "
  "(Hum)"
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
  s2.*11 | s4. s\mp |
  s2.*4 | % 3a
  s2.\dim | s4.\p\> s\pp | s2. | s4. s\omit\mp-\markup{\dynamic mp \italic cantabile} |
  s2.*3 | s4. s\< |
  s2.\mf | s4. s\< | s2.\omit\f-\markup{\dynamic f \italic dolce} | s4.\> s\mp | % 4a
  s2.*4 |
  s2.*3 | s4. s\omit\p-\markup{\dynamic p \italic "molto legato"} |
  s2.*3 | s2 4\< | % 5a
  s2.\mp | s4. s\mp\< | s2.\mf | s2\> s4\omit\pp |
  s2.*4 |
  s2. | s2 s8 s\mp | s2. | s1\cresc |
  s4.\mf\> s\mp | s2.*3 | s2 s8 s4.\< | s2.\mf | s4. s\< | % 6
  s4.\omit\f-\markup{\italic poco \dynamic f} s\> | s2\mf\> s8 s\p | s2. | s4. s\omit\pp-\markup{\dynamic pp \italic "molto dolce"} | % 7a
  s2.*3 |
  s4. s\< | s2.\mp | s2.\> s4\p | % 8a
  s1 | s\dim | s2.\pp | s2.*2 |
}

bass = \relative {
  \global
  R2.*4 |
  R2.*4 |
  R2.*3 | r2 \tuplet 3/2 {des8^\markup "unis." f aes} |
  ces4. des8 bes8. ges16 | aes4. 8^\markup "div." 8 bes | ces4 ees des8 bes | ces4. 8 bes aes | % 3a
  bes4 ges aes8 bes | c4. aes8 8 ges | fes4 4 ees8 aes | des,4.\fermata\breathe 8^\markup "unis." ges aes |
  bes4. aes8 des f, | ees2 \tuplet 3/2 {des8 ees f} | ges4 des ces'8 des | aes4. ges8 \tuplet 3/2 {aes bes ces} |
  des4 ges, ees'8 des | bes4. ges8 8. 16 | % 4a
  ees'8(^\markup "div." des ces) bes aes ges | f4. des8 f aes |
  ges4. f8 ees ges | des4. r | R2.*2 | % 4b
  R2.*3 | r4.\fermata des8 ees f |
  ges4. 8 8 8 | ces,2 \tuplet 3/2 {8 8 8} | bes4 4 aes8 8 | des2 r4 | % 5a
  R2. | r4 r8 ees8 8 des | ces2 8(aes) | des2 r4 |
  R2.*4 |
  R2. | r4 r\fermata r8 aes' | 8 bes ces4 ges \time 4/4 | % 5d
  aes8 bes ces4 ges ces8 8 \time 3/4 |
  bes4. 8 g a | bes4. 8 8 8 | ees,2 4 | d4 4 c8 8 \time 4/4 | % 6a
  f8 8 4.\breathe 8 8 <ees ges> \time 3/4 | % 6b
  des4 ges8(f) ees f | bes,4(bes'8) aes ges <f aes> |
  <ees bes'>4(<f aes>8) <ges bes> <aes bes> aes | % 7a
  <<{\vo ges4(f2)} \new Voice {\vt des2.}>> |
  \ov R2. | r4 r8 des ges aes |
  bes4. aes8 des f, | es2 \tuplet 3/2 {des8(ees) f} | ges4 des ces'8 des | % 7b
  aes4. ges8 \tuplet 3/2 {aes4 8} | bes4 bes, ces8 des \time 4/4 | % 8a
  ees2\fermata r4 des( |
  ces2 <<{\vo des4 ees | fes ges aes2} \new Voice {\vt bes,2 | beses2. ces4}>> | % 8a
  \ov <ges des'>2~8) r | R2. | R\fermata |
}

wordsBass = \lyricmode {
  Dark and dull night, fly hence a -- way,
  And give the ho -- nour to this day
  That sees De -- cem -- ber turn’d to May,
  That sees De -- cem -- ber turn’d to May,
  Why does the chill -- ing win -- ter’s morn
  Smile, like a field be -- set with corn?
  Or smell like a mea -- dow new -- ly shorn
  Thus on the sud -- den? Come and see
  The cause, why things thus fra -- grant be:

  We see him come, __ and know him ours,
  Who, with his sun -- shine and his show’rs,
  turns all the ground to __ flow’rs.
  The no -- bler part of all the house here, 
  is the heart,
  Which we will give him; and be -- queath __ % 6
  This __ hol -- ly, and this i -- vy wreath,
  To do __ him ho -- nour; who’s our King,
  And Lord of all this re -- vel -- ling. % 7
  What sweet -- er mu -- sic can we bring
  Than __ a ca -- rol, for to sing
  The birth of this our heav’n -- ly King.
  \markup\italic "(Hum)"
}

wordsBassMidi = \lyricmode {
  "Dark " "and " "dull " "night, " "fly " "hence " a "way, "
  "\nAnd " "give " "the " ho "nour " "to " "this " "day "
  "\nThat " "sees " De cem "ber " "turn’d " "to " "May, "
  "\nThat " "sees " De cem "ber " "turn’d " "to " "May, "
  "\nWhy " "does " "the " chill "ing " win "ter’s " "morn "
  "\nSmile, " "like " "a " "field " be "set " "with " "corn? "
  "\nOr " "smell " "like " "a " mea "dow " new "ly " "shorn "
  "\nThus " "on " "the " sud "den? " "Come " "and " "see "
  "\nThe " "cause, " "why " "things " "thus " fra "grant " "be: "

  "\nWe " "see " "him " "come, "  "and " "know " "him " "ours, "
  "\nWho, " "with " "his " sun "shine " "and " "his " "show’rs, "
  "\nturns " "all " "the " "ground " "to "  "flow’rs. "
  "\nThe " no "bler " "part " "of " "all " "the " "house " "here, " 
  "\nis " "the " "heart, "
  "\nWhich " "we " "will " "give " "him; " "and " be "queath "  % 6
  "\nThis "  hol "ly, " "and " "this " i "vy " "wreath, "
  "\nTo " "do "  "him " ho "nour; " "who’s " "our " "King, "
  "\nAnd " "Lord " "of " "all " "this " re vel "ling. " % 7
  "\nWhat " sweet "er " mu "sic " "can " "we " "bring "
  "\nThan "  "a " ca "rol, " "for " "to " "sing "
  "\nThe " "birth " "of " "this " "our " heav’n "ly " "King. "
  "(Hum)"
}

pianoRHone = \relative {
  \global
  \vo bes8 des ges4. des8 | ces des~ <des aes'>2 |
  bes8 des ges4. des8 | ces des~ <des aes'>2 |
  <ges bes>4. aes8 <des, des'>4~ | des' ces8 bes aes4 | % 2b
  ges4 f <ees ges> | f aes~ <aes des>~ |
  aes4 ges8 f bes aes | \ov ges4 bes ges | ces ges' ees | <f, aes des>2 des4 | % 2c
  \vo ces8 ees ges4 f8 des | ces ees aes4 ges | % 3a
  ees8 ges ces4 bes8 f | fes aes ces4 fes, |
  des8 ges bes4 des, | c8 ees aes4~8 r | R2. | r4.\fermata\breathe des,8~4~ | % 3b
  <bes des>4 ces8 des <des ges>4~ | <ees ges>2 f4 | % 3c
  \ov <des ges>2 <ces ees>4 | <aes des>2 ees'4 |
  <des f>4 des ges8 f | ees4 \vo <ges bes> ges | % 4a
  <ees ges>2 ces'8 bes | aes4 f des |
  \ov <ces ees>4. des8 <ces ees>4 | <des f> \vo aes'4. bes8 | % 4b
  \vt aes4 ges \vo <bes des> | <ces ees>2 <bes des>8 <aes ces> |
  des2. | <aes ces> | <ces, ees>4 <des f> <ees ges> | % 4c
  <f aes>4.\fermata r8 r4 |
  R2.*12 | % 5a-c
  \ov r4 r <fes aes> | \vo bes aes2\fermata | % 5d
  \ov <fes aes>4 ges2 \time 4/4 ces1 \time 3/4 |
  <d, f bes>4~8 r r4 | R2.*3 \time 4/4 | % 6a
  r2 r4 c \time 3/4 | des2 8 c | des2. |
  aes'2 ges8 f | \ov <aes, des>2.\breathe | % 7a
  \vo bes8 des ges4. des8 | ces des~<des aes'>2 |
  <ges bes>4. aes8 <des, des'>4~ | des' ces bes8 aes | % 7b
  ges4 des <ces ges'>8 ees |
  aes4. ges8 f4~ | 4 ges aes \time 4/4 | ges2\fermata r | % 8a
  R1*2 \time 3/4 | bes,8 des ges4. des8 | % 8b
  ces des~<des aes'>4. des8~ | <des ges bes>2.\fermata |
}

pianoRHtwo = \relative {
  \global \vt
  bes4. aes8 bes des | ces2. | bes4. aes8 bes des | ces2. |
  bes4 ces ges'8 f | ees2 f4 | des2 ces4 | <des f>2 ees4 | % 2b
  <des des'>2 ees8 f | s2.*3 |
  ces4. aes8 bes4 | ces4. aes8 ces des | ees2 des4 | fes2 4 | % 3a
  des2 4 | ces2~8 r | R2. | r4. des8 ces4 |
  s2 <<{\vt ges'8 f | des4} \new Voice {\vo \hideNotes d4_~ | d}>> ces8 bes ces4 | s2.*2 |
  s2. | s4 ges'8 f  ees des | s2 ces4 | des2 s4 | % 4a
  s2. | s4 aes'2~ | \vo <aes ces> \vt f4 | ges aes8 ges f ees |
  ges4. f8 ees ges~ | 4 fes2 | s2.*2 |
  R2.*12 | % 5a-c
  r4 r s | ges2. | s2. \time 4/4 | fes4 ees2. \time 3/4 |
  s2.*4 | s1 | s2.*2 | % 6
  des4 c8 bes~<bes des> ces | s2. | bes4. aes8 bes des | ces2. | % 7a
  bes4 ces ges'8 f | ees2 des4 | ces4. bes8 ces ees |
  <ces des>2. | des2 fes4 | des \ss \lh ces\fermata \hs \rh r2 | % 8a
  R1*2 \time 3/4 | bes4. aes8 bes des | ces2. | s |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s2.\omit\p-\markup{\dynamic p \italic "legato e sempre"} | s2.*3 |
  s2.*3 | s4. s\< |
  s2.\mp | s4 s2\< | s2.\mf | s2\> s4\mp |
  s2.*4 | % 3a
  s2.\dim | s2\p\> s4\! | s2. | s4. s\mp |
  s2.*3 | s4 s2\< |
  s2.\mf | s2.*2 | s2\> s4\mp | % 4a
  s2.*4 |
  s2. | s2\> s4\p | s2. | s4. s-\markup "(Organ tacet)" |
  s2.*12 | % 5a-c
  s2 s4\pp | s2. | s\mp | s1\cresc | % 5d
  s4.\> s\p | s2.*3 | % 6a
  s2. s4\mp | s2.*2 |
  s2. | s\> | s\omit\pp-\markup{\dynamic pp \italic "molto dolce"} | s2. | % 7a
  s2.*3 |
  s4. s\< | s2.\mp | s1\dim | s1*2 | s2.\pp | s2.*2 | % 8
}

pianoLHone = \relative {
  \global
  \vo des2. | ees2 f4 | ges2.~ | 2. |
  \vt ges,2. | \vo ges'2 aes4 | bes aes ges | aes2.~ |
  aes4 bes8 aes ges f | bes4 <ees ges>8 <des f> <ces ees> <bes des> | % 2c
  <aes ces ees>2. | <aes des>2 <f aes>4 |
  <des ges>2.~ | <<{\vth des2.} \new Voice {\vo aes'2 8 bes}>> | \vo ces4. aes8 bes4 | <aes ces>2. | % 3a
  <ges bes>2. | <ees aes>2~8 r | R2. | r4.\fermata\breathe des8~<des ees>4~ |
  des4 ees8 f bes aes | ges2 aes4~ | 4 bes4. aes8 | ges4 f aes8 ges |
  f4 ges8 aes bes aes | ges2 bes4 | ces4. bes8 aes ges | f2 aes4 | % 4a
  ges4. f8 ges4 | aes4~<des, aes'>2~ | 2.~ | 2~ <des des'>4~ |
  des'4 ees8 des ces bes | ces2. | \ov aes4. bes8 ces4 | des4.\fermata r8 r4 |
  R2.*12 | % 5a-c
  r4 r \vo des8 ces | <ees, des'>4 <fes ces'>2\fermata | % 5d
  <fes aes>8(<fes bes>) <ees ges ces>2 \time 4/4 |
  <fes aes ces>8~<fes bes des> <ges ces>2~ <aes ces>4 \time 3/4 |
  bes4~8 r r4 | R2.*3 \time 4/4 | % 6a
  r2 r4 aes8 ges \time 3/4 | f4 bes4. aes8 | f4 bes8 c bes aes |
  <ges bes>4 aes8 ges aes4 | ges4 f2 | des2. | ees2 des4~ | % 7a
  des4 ees8 f bes aes | <ges ces>2~<f ces'>4 | ees4. des8 ees ges |
  f4 ees des | aes'4. ges8 aes bes~ \time 4/4 | 4 s r2 | % 8a
  R1*2 \time 3/4 | des,2. | ees2 f4 | <ges bes>2. |
}

pianoLHtwo = \relative {
  \global \vt
  ges,2.~ | 2. | ges'2 f4 | ees2 des4~ |
  \vo des4 ees8 f bes aes \vt | ces,2. bes2 aes4 | des2 ces4 |
  bes2 ces8 des | ees2. | aes, | des4 des,2~ |
  des2.~ | 2. | des'2.~ | 2. | % 3a
  ees2. | aes,2~8 r | R2. | r4. r8 r4 |
  ges2. | ces | bes2 aes4 | des2 ces4 |
  bes2 ces8 des | ees2. | aes2 aes,4 | des2.~ | 2.~ | 4~8 r r4 | s2.*2 |
  ees2. | fes2 8 ges | s2.*2 |
  R2.*12 | % 5a-c
  r4 r des | s2. | fes,4 ees2 \time 4/4 | fes4 ces'4. bes8 aes4 \time 3/4 | % 5d
  bes2.~ | 2~8 r | R2.*2 \time 4/4 | % 6a
  r2 r4 f'8 ees \time 3/4 | des4 ges8 f ees f | bes,4. aes'8 ges f |
  ees4 f8 ges aes4 | des,2. | ges,2.~ | 2.~ | % 7a
  ges2.~ | 2.~ | 2.~ |
  ges2 8 aes | bes2 ces8 des \time 4/4 | ees2\fermata r | % 8a
  R1*2 \time 3/4 | ges,2.~ | 2.~ | 2.\fermata |
}

#(set-global-staff-size 17)

\book {
  \paper {
    output-suffix = single
  }
  \score {
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics \wordsSop
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsAlto
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
% \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsTenor
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsBass
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
  }
  \score {
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics \wordsSop
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsTenor}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsBass}
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
  }
  \score {
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsAlto
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsTenor}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsBass}
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
  }
  \score {
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsTenor
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsBass}
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
  }
  \score {
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsTenor}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsBass
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics \wordsSop
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsTenor}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsBass}
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsAlto
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsTenor}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsBass}
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsTenor
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsBass}
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsTenor}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsBass
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics \wordsSopMidi
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
%            \addlyrics \wordsAltoMidi
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
% \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
%            \addlyrics \wordsTenorMidi
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
%            \addlyrics \wordsBassMidi
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = piano \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
            \new Dynamics \dynamicsPiano
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    output-suffix = midi-alto
  }
  \score {
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
%            \addlyrics \wordsSopMidi
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsAltoMidi
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
% \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
%            \addlyrics \wordsTenorMidi
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
%            \addlyrics \wordsBassMidi
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = piano \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
            \new Dynamics \dynamicsPiano
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    output-suffix = midi-tenor
  }
  \score {
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
%            \addlyrics \wordsSopMidi
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
%            \addlyrics \wordsAltoMidi
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
% \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsTenorMidi
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
%            \addlyrics \wordsBassMidi
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = piano \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
            \new Dynamics \dynamicsPiano
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
    output-suffix = midi-bass
  }
  \score {
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
%            \addlyrics \wordsSopMidi
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
%            \addlyrics \wordsAltoMidi
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
% \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
%            \addlyrics \wordsTenorMidi
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsBassMidi
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = piano \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
            \new Dynamics \dynamicsPiano
            \new Voice \pianoLHone
            \new Voice \pianoLHtwo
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
