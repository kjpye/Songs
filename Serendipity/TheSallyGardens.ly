\version "2.27.6"

\include "../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "The Sally Gardens"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "English Folk Tune"
  arranger    = "Arr. Michael Larkin"
%  opus        = "opus"

%  poet        = "poet"
%  meter       = "meter"
%  piece       = "piece"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

global = {
  \key d \major
  \time 4/4
  \partial 4
}

TempoTrack = {
  \tempo 4=74
%  \set Score.tempoHideNote = ##t
  s4
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "2a" } s4 s1*3
  \textMark \markup { \box "2b" } s1*3
  \textMark \markup { \box "3a" } s1*3
  \textMark \markup { \box "3b" } s1*3
  \textMark \markup { \box "3c" } s1*3
  \textMark \markup { \box "4a" } s1*3
  \textMark \markup { \box "4b" } s1*2
  \textMark \markup { \box "4c" } s1*3
  \textMark \markup { \box "5a" } s1*3
  \textMark \markup { \box "5b" } s1*3
  \textMark \markup { \box "5c" } s1*4
  \textMark \markup { \box "6a" } s1*3
  \textMark \markup { \box "6b" } s1*3
  \textMark \markup { \box "6c" } s1*3
  \textMark \markup { \box "7a" } s1*3
  \textMark \markup { \box "7b" } s1*2
  \textMark \markup { \box "7c" } s1*2 s2.
}

dynamicsWomen = {
  \override DynamicTextSpanner.style = #'none
  s4 s1*3 || s2. s4\mp s1*2 |
  s1*3 || s1*2 s2. s4\mf || s1 s2. s4\cresc s1 | % 3
  s2.\f s4\mp s2 s\cresc s2.\dim s4\mp || s1*5 |
  s2. s4\mf s2 s\cresc s2. s4\dim || s1*3 | s4 s2.\mf s1 s4 s2.\mf s1 |
  s1 s-\markup\italic "poco rit." s2.-\markup\italic "a tempo" s4\mp || s1 s2 s\dim s2. s4\f || s1*3 | % 6
  s2. s4\mf s1*2 || s1 s2 s-\markup\italic rit. || s2-\markup\upright\bold Slowly s\p s1 s4 \after 4. \omit\ppp s2\dim
}

soprano = \relative {
  \global
  r4 | R1*3 |
  r2 r4 d'8^\markup\italic unis. (e) | fis4 e8(d) e4 fis8(a) | b2 a4 d8(a) |
  b4 a8(fis) e4. d8 | 2. 8(e) | fis4 e8(d) e4 fis8(a) | % 3a
  b2 a4 d8(a) | b4 a8(fis) e4. d8 | 2 r4 a' |
  d4 cis8(a) b4 d | cis2 a4 fis8 a | b4 a8(fis) a(b) d(e) |
  d2 r4 d,8(e) | fis4 e8 d e4 fis8(a) | b2 a4 d8(a) | % 4a
  b4 a8(fis) 4. d8 | 2 r |
  R1*3 |
  r2 r4 d'8 cis | b4 cis8 d a4 b8 cis | d4 cis8(d) g(fis) e4 | % 5a
  d2. r4 | \apart R1*2 |
  r4 \auto d8(a) b4 a8(fis) | e(fis) g4 fis2 | r4 a d cis8(a) | b4 d cis(d8 e) |
  d2 r | a8(b) d(e) d4 r | r2 r4 d8 cis | % 6a
  b4.(cis8) a4 d8(a) | b4 a8(fis) e4. d8 | 2 r4 a' |
  d4 cis8(a) b4 d | cis2 a4 fis8 a | b4 a8(fis) a(b) d(e) |
  d2 r4 d,8(e) | fis4 e8 d e4 fis8(a) | b2 a4 d8(a) | % 7a
  b4 a8(fis) e4. d8 | d2 r |
  r2 r4 d'8(a) | b4 a8(fis) e4. d8 | 2.\fermata
  \bar "|."
}

wordsSop = \lyricmode {
  Down by the Sal -- ly gar -- dens my love and I did meet.
  She passed the Sal -- ly gar -- dens on lit -- tle snow -- white feet.
  She bade me take love ea -- sy~ as the leaves grow on the trees
  But I be -- ing young and fool -- ish with her did not a -- gree.

  In a field by the ri -- ver my love and I did stand,
  She laid her snow -- white hand.
  She bade me take love ea -- sy on the weirs,
  He was fool -- ish and now am full of tears.

  She bade me take love ea -- sy as the grass grows on the weirs.
  But I be -- ing young and fool -- ish and now am full of tears,
  And now am full of tears.
}

wordsSopMidi = \lyricmode {
  "Down " "by " "the " Sal "ly " gar "dens " "my " "love " "and " "I " "did " "meet. "
  "\nShe " "passed " "the " Sal "ly " gar "dens " "on " lit "tle " snow "white " "feet. "
  "\nShe " "bade " "me " "take " "love " ea "sy~ " "as " "the " "leaves " "grow " "on " "the " "trees "
  "\nBut " "I " be "ing " "young " "and " fool "ish " "with " "her " "did " "not " a "gree. "

  "\nIn " "a " "field " "by " "the " ri "ver " "my " "love " "and " "I " "did " "stand, "
  "\nShe " "laid " "her " snow "white " "hand. "
  "\nShe " "bade " "me " "take " "love " ea "sy " "on " "the " "weirs, "
  "\nHe " "was " fool "ish " "and " "now " "am " "full " "of " "tears. "

  "\nShe " "bade " "me " "take " "love " ea "sy " "as " "the " "grass " "grows " "on " "the " "weirs. "
  "\nBut " "I " be "ing " "young " "and " fool "ish " "and " "now " "am " "full " "of " "tears, "
  "\nAnd " "now " "am " "full " "of " "tears. "
}

wordsAbove = \lyricmode {
  \*52 \skip 1
  a -- gree.

  \*13 ""
  She laid her snow -- white hand.
  \*54 ""
}

alto = \relative {
  \global
  r4 | R1*3 |
  r2 r4 d'8^\markup\italic unis. (e) | fis4 e8(d) e4 fis8(a) | b2 a4 d8(a) |
  b4 a8(fis) e4. d8 | 2. 8(e) | fis4 e8(d) e4 fis8(a) | % 3a
  b2 a4 d8(a) | b4 a8(fis) e4. d8 | 2 r4 a' |
  fis4 4 g fis | 2 4 8 8 | g4 fis4 4 a |
  fis2 r4 d | 8(cis) b a b4 d | d(e) fis a | % 4a
  a8(g) d4 d cis | a2 r |
  R1*3 |
  r2 r4 a'8 8 | a(g) g fis e4 fis8 e | fis4 a b8(a) g4 | % 5a
  fis2. r4 | r2 r4 d8(e) | d4 e8(fis) a4 fis8(e) |
  d2 cis4 \apart r | R1 \auto | r4 a' fis4 4 | e fis8(g) a2 |
  d,2 r | fis4 g fis r | r2 r4 a8 fis | % 6a
  fis4(e) fis r | \apart b a8(fis) e4. d8 | 2 r4 a' | \auto
  fis4 4 g fis | 2 4 8 8 | g4 fis4 4 a |
  fis2 r4 d | 8(cis) b a b4 d8(e) | fis4(e) fis a | % 7a
  a8(g) fis4 d cis | a2 r |
  r2 r4 a' | 8(g) fis4 d cis | a2.\fermata
}

wordsAlto = \lyricmode {
  Down by the Sal -- ly gar -- dens my love and I did meet.
  She passed the Sal -- ly gar -- dens on lit -- tle snow -- white feet.
  She bade me take love ea -- sy~ as the leaves grow on the trees
  But I be -- ing young and fool -- ish with her did not a -- gree.

  In a field by the ri -- ver my love and I did stand,
  and on my lean -- ing shoul -- der,
  She bade me take love ea -- sy on the weirs,
  He was fool -- ish now am full of tears.

  She bade me take love ea -- sy as the grass grows on the weirs.
  But I be -- ing young and fool -- ish and now am full of tears,
  And now am full of tears.
}

wordsAltoMidi = \lyricmode {
  "Down " "by " "the " Sal "ly " gar "dens " "my " "love " "and " "I " "did " "meet. "
  "\nShe " "passed " "the " Sal "ly " gar "dens " "on " lit "tle " snow "white " "feet. "
  "\nShe " "bade " "me " "take " "love " ea "sy~ " "as " "the " "leaves " "grow " "on " "the " "trees "
  "\nBut " "I " be "ing " "young " "and " fool "ish " "with " "her " "did " "not " a "gree. "

  "\nIn " "a " "field " "by " "the " ri "ver " "my " "love " "and " "I " "did " "stand, "
  "\nand " "on " "my " lean "ing " shoul "der, "
  "\nShe " "bade " "me " "take " "love " ea "sy " "on " "the " "weirs, "
  "\nHe " "was " fool "ish " "now " "am " "full " "of " "tears. "

  "\nShe " "bade " "me " "take " "love " ea "sy " "as " "the " "grass " "grows " "on " "the " "weirs. "
  "\nBut " "I " be "ing " "young " "and " fool "ish " "and " "now " "am " "full " "of " "tears, "
  "\nAnd " "now " "am " "full " "of " "tears. "
}

wordsCentre = \lyricmode {
  Down by the Sal -- ly gar -- dens my love and I did meet.
  She passed the Sal -- ly gar -- dens on lit -- tle snow -- white feet.
  She bade me take love ea -- sy~ as the leaves grow on the trees
  But I be -- ing young and fool -- ish with her did not a -- gree.

  In a field by the ri -- ver my love and I did stand,
  and on my lean -- ing shoul -- der,
  She bade me take love ea -- sy on the weirs,
  He was \set associatedVoice = soprano fool -- ish and now am full of tears.

  She bade me take love ea -- sy as the grass grows on the weirs.
  But I be -- ing young and fool -- ish and now am full of tears,
  And now am full of tears.
}

dynamicsMen = {
  \override DynamicTextSpanner.style = #'none
  s4 s1*3 || s2. s4\mp s1*2 |
  s1*3 || s1*2 s2. s4\mf || s1 s2. s4\cresc s1 | % 3
  s2.\f s4\mp s2 s\cresc s2.\dim s4\mp || s1*4 s2. s4\mf |
  s1 s2 s\cresc s2. s4\dim || s2. s4\mf s1*2 || s1 s2. s4\f s1*2 |
  s1 s-\markup\italic "poco rit." s-\markup\italic "a tempo" || s1 s2 s\dim s2. s4\f || s1*3 | % 6
  s2. s4\mp s1*2 || s1 s2 s-\markup\italic rit. || s2-\markup\upright\bold Slowly s\p s1 s4 \after 4. \omit\ppp s2\dim
}

tenor = \relative {
  \global
  r4 | R1*3 |
  r2 r4 d8^\markup\italic unis. (e) | fis4 e8(d) e4 fis8(a) | b2 a4 d8(a) |
  b4 a8(fis) e4. d8 | 2. 8(e) | fis4 e8(d) e4 fis8(a) | % 3a
  b2 a4 d8(a) | b4 a8(fis) e4. d8 | 2 r4 a' |
  d4 4 4 4 | cis2 4 8 8 | d(cis) d4 cis b8(cis) |
  a2 r4 d,8(e) | a4 g8 fis g4 c | b4.(cis8) d4 d | % 4a
  d4 a b a8(g) | fis 2 r |
  R1*2 | r2 r4 d8^\markup\italic unis. e |
  fis4(e8 d) e4 fis8(a) b2 a4 d8(a) | b4 a8(fis) e4. d8 | % 5a
  d2. 8(e) | fis4 e8(d) e4 fis8(a) | b2 a4 d8(a) |
  b4 a8(fis) e4. d8 | 2 r4 a' | d cis8(a) b4 d | cis(b) a fis8 a |
  b4 a8(fis) a(b) d(e) | d2 r4 d,8(e) | fis4 e8(d) e4 fis8(a) | % 6a
  b2 a4 d8(a) | b4 a8(g) e4. d8 | 2 r4 a' |
  d4 4 4 4 | cis2 4 8 8 | d8(cis) d4 cis b8(cis) |
  a2 r4 d,8(e) | a4 g8 fis g4 c | b4.(cis8) d4 d | % 7a
  d4 d b8(a) g4 | fis2 r |
  r2 r4 d' | d d b8(a) g4 | g2(fis4\fermata) 
}

wordsMen = \lyricmode {
  Down by the Sal -- ly gar -- dens my love and I did meet.
  She passed the Sal -- ly gar -- dens on lit -- tle snow -- white feet.
  She bade me take love ea -- sy~ as the leaves grow on the trees
  But I be -- ing young and fool -- ish with her did not a -- gree.

  In a field by the ri -- ver my love and I did stand,
  and on my lean -- ing shoul -- der,
  she laid her snow -- white hand.
  She bade me take love ea -- sy as the grass grows on the weirs,
  But I was young and fool -- ish and now am full of tears.

  She bade me take love ea -- sy as the grass grows on the weirs.
  But I be -- ing young and fool -- ish and now am full of tears,
  And now am full of tears.
}

wordsMenMidi = \lyricmode {
  "Down " "by " "the " Sal "ly " gar "dens " "my " "love " "and " "I " "did " "meet. "
  "\nShe " "passed " "the " Sal "ly " gar "dens " "on " lit "tle " snow "white " "feet. "
  "\nShe " "bade " "me " "take " "love " ea "sy~ " "as " "the " "leaves " "grow " "on " "the " "trees "
  "\nBut " "I " be "ing " "young " "and " fool "ish " "with " "her " "did " "not " a "gree. "

  "\nIn " "a " "field " "by " "the " ri "ver " "my " "love " "and " "I " "did " "stand, "
  "\nand " "on " "my " lean "ing " shoul "der, "
  "\nshe " "laid " "her " snow "white " "hand. "
  "\nShe " "bade " "me " "take " "love " ea "sy " "as " "the " "grass " "grows " "on " "the " "weirs, "
  "\nBut " "I " "was " "young " "and " fool "ish " "and " "now " "am " "full " "of " "tears. "

  "\nShe " "bade " "me " "take " "love " ea "sy " "as " "the " "grass " "grows " "on " "the " "weirs. "
  "\nBut " "I " be "ing " "young " "and " fool "ish " "and " "now " "am " "full " "of " "tears, "
  "\nAnd " "now " "am " "full " "of " "tears. "
}

wordsBelow = \lyricmode {
  \*54 \skip 1

  In a field by the ri -- ver my love and I did stand,
  and on my lean -- ing shoul -- der,
  she laid her snow -- white hand.
  She bade me take love ea -- sy as the grass grows on the weirs,
  But I was young and fool -- ish and now am full of tears.

  \*34 ""
}

bass = \relative {
  \global
  r4 | R1*3 |
  r2 r4 d8^\markup\italic unis. (e) | fis4 e8(d) e4 fis8(a) | b2 a4 d8(a) |
  b4 a8(fis) e4. d8 | 2. 8(e) | fis4 e8(d) e4 fis8(a) | % 3a
  b2 a4 d8(a) | b4 a8(fis) e4. d8 | 2 r4 a' |
  b4 4 4 4 | 2 a4 8 8 | g4 d fis g |
  d2 r4 d | d d8 8 4 4 | g,2 d'4 fis | % 4a
  g4 fis g a, | d2 r |
  R1*2 | r2 r4 d8^\markup\italic unis. e |
  fis4(e8 d) e4 fis8(a) b2 a4 d8(a) | b4 a8(fis) e4. d8 | % 5a
  d2. 8(e) | fis4 e8(d) e4 fis8(a) | b2 a4 d8(a) |
  b4 a8(fis) e4. d8 | 2 r4 a' | d cis8(a) b4 d | cis(b) a fis8 a |
  b4 a8(fis) a(b) d(e) | d2 r4 d,8(e) | fis4 e8(d) e4 fis8(a) | % 6a
  b2 a4 d8(a) | b4 a8(g) e4. d8 | 2 r4 a' |
  b4 4 4 4 | 2 a4 8 8 | g4 d fis g |
  d2 r4 d | d d8 8 4 4 | g,2 d'4 fis | % 7a
  g4 d g a, | d2 r |
  r2 r4 fis | g d g, a | d2.\fermata
}

pianoRHone = \relative {
  \global
  d''8 e | fis g16 fis e8 d \vo b'4. cis8 |
  <e, e'>2 <d d'>4 \ov d'8 a | b cis16 b a8 fis e fis16 g e8 d |
  \vo d8 e4 b'8 \ov <d, a'>4 d,8 e | fis8 g16 fis e8 d e4 fis16 g a8 | % 2b
  \vo b4. cis16 b a4 d8 a |
  b4 a8 d, e fis16 g e8 d | d a' d cis d a fis e | % 3a
  \ov fis8 g16 fis e8 d e4 fis8 a |
  \vo b4. cis8 a4 d8 a | b cis16 b a8 d e fis16 g e8 d | % 3b
  d8 e4 cis8 <fis, a d>4 a |
  <fis d'>4 cis'8 a <g b>4 <fis d'> | <fis cis'>2 <fis a>4 fis8 a | % 3c
  <g b>4 a8 fis a b d e |
  fis4. e8 \ov <a, d>4 <fis d'>8 <a e'> | % 4a
  \vo fis'4 \ov <g, b e>8 <fis a d> <g b e>4 \vo d'8 a |
  <b, b'>2 \ov <fis' a>4 d''8 a |
  b8 cis16 b a8 fis e fis16 g e8 g | fis g16 fis e8 d \vo b4. cis8 | % 4b
  a2. d8 a | b cis16 b a8 d e fis16 g e8 d | % 4c
  \ov <fis, d'>4. <a e'>8 <d fis>4 r |
  \vo fis4 e8 d \ov <g, b e>4 <fis d'>8 <a cis> | % 5a
  \vo b4 \ov <g cis>8 <fis d'> <e a>4 <fis b>8 <e g cis> |
  <fis b d>4 <e a cis>8 <d a' d> <b' g'> <a fis'> <g e>4 |
  <fis a d>2. d8 e | fis4 e8 d e4 <d fis>8 <e a> | % 5b
  \vo <d d'>2 <e a>4 d'8 a |
  b8 cis d a <cis, b'>4 a'8 fis | e fis g4 <a, fis'>2 | % 5c
  \ov r4 <e' a> <fis b d> \vo cis'8 a | \ov <e b'>4 d' \vo cis d8 e |
  \ov <g, d'>4 \vo a8 fis <cis fis a>4 <g' b> | % 6a
  a8 b d e \ov <a, d>4 <fis d'>8 <a e'> |
  \vo fis'4 e8 d \ov <g, b e>4 \vo d'8 cis |
  b2 \ov <fis a>4 r | \vo b8 cis16 b a8 fis e4. d8 | % 6b
  d8 e4 g8 <d a'>4 a' |
  <fis d'>4 cis'8 a <g b>4 <fis d'> | <fis cis'>2 <fis a>4 fis8 a | % 6c
  <g b>4 a8 fis a b d e |
  fis4. e8 \ov <a, d>4 <fis d'>8 <a e> | % 7a
  \vo fis'4 \ov <g, b e>8 <fis a d> <g b e>4 \vo fis'8 a |
  <b, b'>2 \ov <d a'>4 r |
  b'8 cis16 b a8 fis e fis16 g e8 g | % 7b
  fis8 g16 fis e8 d <d b'>4. <cis cis'>8 |
  \vo <e e'>2 <d d'>4 d8^\markup\bold Slowly a | % 7c
  b8 cis16 b a8 fis e8 fis16 g e8 d | 8 e4 \ov b'8 <d, a'>4\fermata
}

pianoRHtwo = \relative {
  \global \vt
  s4 | s2 e'' | a2. s4 | s1 |
  a,2 s | s1 | e2 8 d fis4 |
  a8 g d4 d cis | a2. r4 | s1 | % 3a
  e'2 8 d fis4 | g a b g | a2 s4 a8 g |
  s4 fis s2 | s2. fis4 | s4 fis fis a |
  d4 a s2 | s2. fis4 | 4 e s2 | % 4a
  s1 | s2 e |
  e4 cis d2 | a'8 g d4 g g | s1 |
  d'8 cis <g b>4 s2 | a8 g s2. | s1 | % 5a
  s1*2 | fis4 e8 fis s4 fis |
  d4 fis e2 | b s | s2. fis'4 | s2 a |
  s4 fis s2 | fis4 g s2 | d'8 cis <g b>4 s fis | % 6a
  fis4 e s2 | a8 g fis4 d cis | a2 s4 a'8 g |
  s4 fis s2 | s2. fis4 | s fis4 4 a |
  d4 a s2 | d8 cis s2 a4 | fis'4 e s2 | % 7a
  s1*2 |
  a2. a,4 | 8 g fis4 d cis | a2 s4
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s4\mp s2 s\cresc s1\dim s || s2. s4\mp s1*2 |
  s1*3 || s1*2 s2. s4\mf || s1 s2. s4\cresc s1 | % 3
  s4\f s2\dim s4\mp | s2 s\cresc | s2.\dim s4\mp || s1 s2. s8\< s\! || s4 s\> s2\! | s1 | s2. s4\mf |
  s1 s2 s\cresc s2. s4\dim || s2. s4\mf s1*2 || s1 s2. s4\mf s1*2 |
  s1 | s2.-\markup\italic "poco rit." s4\mf | s1-\markup\italic "a tempo" || s1 | s2 s\dim | s2. s4\f || s1*3 | % 6
  s2. s4\mp | s1*2 || s1 | s2 s-\markup\italic rit. || s2. s4\p s1 | s8 s\dim \after 4. \omit\ppp s2
}

pianoLHone = \relative {
  \global
  r4 | \vo cis d \ov b8 cis e g | <a, cis>2. r4 |
  <fis b d>4 <fis a cis> <fis g b> <cis g' b> |
  \ov b'4 g \ov <fis a> r | \vo r4 a' r8 b a4 | \ov g8 a cis4 <fis, a> <b d> | % 2b
  <g d'>4 <fis a> <g b> <a, g'> | \vo g'2 fis4 a | \ov d a \vo r8 b c4 | % 3a
  \ov g8 a cis4 <fis, a> <b d> | <g d'> <fis d'> <g d'> <a cis> | \vo g'2 s |
  \ov \*8 <b, d>8 | \*4 <b cis> \*4 <a cis> | % 3c
  \vo d8 cis \ov <d, d'>4 <fis a> \vo b8 cis |
  \ov <d, d'>4 <a' e'> <d fis> r | \ov d a \vo r8 b c4 | % 4a
  \ov g,8 d' b' cis <d, d'>4 r \clef treble |
  <d' g b>4 <d fis a> <d e g> <a e' g> | <d a'>2 \clef bass g,8 a cis e | % 4b
  <fis, a>2 <b, fis'> | <g' d'>4 <fis a> <g b> <a cis> | d a d, r | % 4c
  \vo r4 a' r8 b4. | \ov <g d'>2 <a cis>4 d8 a | b4 a8 fis <e e'>4 <a cis> | % 5a
  d,8 a' d cis d a fis a | d a4. \vo r8 b a c | \ov g,8 d' b'4 <fis a> <b d> |
  <g b>4 <d a'> \vo r8 e g4 | <g, d'>2 r4 a' | \ov d cis8 a b4 d | \vo cis b cis2 |
  \ov <g b>4 <d d'> a'8 b d e | d4 <b e> <d fis> r | d a \vo r8 b a4 | % 6a
  \ov g,8 d' b' cis <d, d'>4 r | <g d'> <d d'> \vo b'8 a \ov <a, g'>4 | % 6b
  \vo g'2 \ov <d fis>4 a' |
  \*8 <b d>8 | \*4 <b cis> \*4 <a cis> | % 6c
  \vo d cis \ov <d, d'>4 <fis a> \vo b8 cis |
  \ov <d, d'>4 <a' e'> <d fis> r | d a \vo r8 b c4 | \ov g8 a cis e <fis a>4 r \clef treble | % 7a
  <d g b>4 <d fis a> <d e g> <a e' g> | <d a'>2 \clef bass g,8 a cis e |
  <fis a>2. <fis, d'>4 | <g d'> <d d'> \vo b'8 a \ov <a, g'>4 | \vo g'2 <d, d' fis>4\fermata
}

pianoLHtwo = \relative {
  \global \vt
  s4 | fis,2 s | s1*2 || fis2 s | d' d | s1 |
  s1 | d2. s4 | s2 d || s1*2 | d'4 a d, a' || s1*2 | g4 s s g | % 3
  s1*8 |
  d2 2 | s1*2 || s1 | s2 d | s1 || s2 a | s d | s1 | fis2 4 8 a |
  s1*2 | s2 d, || s1 | s2 g4 s | d a s2 || s1*2 | g'4 s2 g4 | % 6
  s1 | s2 d | s1 || s1*2 || s1 | s2 g,4 s | d' a s
}

#(set-global-staff-size 18)

\book {
  \paper {
    output-suffix = single-sep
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
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
            \new Voice \tenor
            \addlyrics \wordsMen
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
            \new Voice \bass
            \addlyrics \wordsMen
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
      \context { \Lyrics
        autoExtenders = ##t
      }
    }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single
   }
  \score {
    <<
      <<
        \new ChoirStaff <<
                                % Joint soprano/alto staff
 	  \new Lyrics = aboveLyrics
          \new Staff = women \with {
            instrumentName = #"Soprano/Alto"
            shortInstrumentName = #"SA"
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = women} \dynamicsWomen
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \partCombine \soprano \alto
	    \new NullVoice = soprano \soprano
            \new NullVoice = alto \alto
          >>
	  \new Lyrics = centreLyrics
                                % Joint tenor/bass staff
          \new Staff = men \with {
            instrumentName = #"Tenor/Bass"
            shortInstrumentName = #"TB"
            printPartCombineTexts = ##f
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = men} \dynamicsMen
            \new Voice \partCombine \tenor \bass
	    \new NullVoice = tenor \tenor
	    \new NullVoice = bass \bass
          >>
	  \new Lyrics = belowLyrics	 
	  \context Lyrics = aboveLyrics \lyricsto soprano \wordsAbove
	  \context Lyrics = centreLyrics \lyricsto alto \wordsCentre
	  \context Lyrics = belowLyrics \lyricsto tenor \wordsBelow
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
            \new Voice \tenor
            \addlyrics {\tiny \wordsMen}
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
            \new Voice \tenor
            \addlyrics {\tiny \wordsMen}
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
            \new Voice \tenor
            \addlyrics \wordsMen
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
            \new Voice \tenor
            \addlyrics {\tiny \wordsMen}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
            \new Voice \bass
            \addlyrics \wordsMen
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
            \new Voice \tenor
            \addlyrics {\tiny \wordsMen}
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
            \new Voice \tenor
            \addlyrics {\tiny \wordsMen}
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
            \new Voice \tenor
            \addlyrics \wordsMen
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
            \new Voice \tenor
            \addlyrics {\tiny \wordsMen}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
            \new Voice \bass
            \addlyrics \wordsMen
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
      \context { \Lyrics
        autoExtenders = ##t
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
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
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
             \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
            \new Voice \tenor
%            \addlyrics \wordsMenMidi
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
            \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
            \new Voice \bass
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
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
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
             \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
            \new Voice \tenor
%            \addlyrics \wordsMenMidi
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
            \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
            \new Voice \bass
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
    output-suffix = midi-men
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
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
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
             \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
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
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
            \new Voice \tenor
            \addlyrics \wordsMenMidi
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
            \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
            \new Voice \bass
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
