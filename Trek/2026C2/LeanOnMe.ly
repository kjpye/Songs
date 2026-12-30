\version "2.27.6"

\include "../../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Lean on Me"
  subtitle    = \markup{with \italic "We Shall Overcome"}
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

%  composer    = "composer"
  arranger    = "Mark Hayes"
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
  \key c \major
  \time 4/4
}

TempoTrack = {
  \tempo "Slowly, with resolve" 4=76 s1*16
  \tempo "Slightly faster" 4=80-84 s1*57
  s2 \once\set Score.tempoHideNote = ##t \tempo "rit." 4=76 s2
  \tempo Broadly 4=72 s2.
  \once\set Score.tempoHideNote = ##t \tempo "rit." 4=68 s4 | s1 |
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "1a" } s1*3
  \textMark \markup { \box "1b" } s1*3
  \textMark \markup { \box "1c" } s1*3
  \textMark \markup { \box "2a" } s1*3
  \textMark \markup { \box "2b" } s1*3
  \textMark \markup { \box "2c" } s1*3
  \textMark \markup { \box "3a" } s1*3
  \textMark \markup { \box "3b" } s1*3
  \textMark \markup { \box "3c" } s1*3
  \textMark \markup { \box "4a" } s1*2
  \textMark \markup { \box "4b" } s1*2
  \textMark \markup { \box "4c" } s1*3
  \textMark \markup { \box "5a" } s1*3
  \textMark \markup { \box "5b" } s1*3
  \textMark \markup { \box "5c" } s1*3
  \textMark \markup { \box "6a" } s1*3
  \textMark \markup { \box "6b" } s1*3
  \textMark \markup { \box "6c" } s1*3
  \textMark \markup { \box "7a" } s1*3
  \textMark \markup { \box "7b" } s1*2
  \textMark \markup { \box "7c" } s1*3
  \textMark \markup { \box "8a" } s1*3
  \textMark \markup { \box "8b" } s1*3
  \textMark \markup { \box "9a" } s1*3
  \textMark \markup { \box "9b" } s1*2
  \textMark \markup { \box "10a" } s1*2
  \textMark \markup { \box "10b" } s1*3
}

drumPitchNames.cc = #'crashcymbal
#(define mystyle
  '((crashcymbal cross   #f  5)
    (bass        default #f -1)
  ))

midiDrumPitches.bass = des

DrumTrack = \drummode {
  R1*44 |
  \stemUp \override NoteHead.style = #'cross
  r8^\markup\italic Handclaps cc r4 \*12 {r8 cc r4} r2^\markup\italic "End handclaps"
  R1*25 |
}

ChordTrack = \chordmode {
  c2/e f4 d:m7.5- | c2/g g4:7sus4 g:7 | c2 f |
  c4. d8:m/c c4. d8:m/g | c2 f | c4. d8:m/c c2 |
  s2 f4 e:7 | a2:m d | f \tuplet 3/2 {d4:m7 g/d d:m7} |
  g2 f4/g g/f | c2/e g4/f f | c4. d8:m/c c2 | % 2a
  f4 g8/f f g4 gis:7 | a2:m aes4:aug f:m6/aes | c2/g a4:m d:7.5- |
  c2/g g4 g:7 | c2 s8 d:m e:m f | s2 s8 e:m d:m c |
  s8 f/c c4. d8:m e:m g:7 | s4. c8 s2 | s2 s8 d:m e:m f | % 3a
  s2 s8 e:m d:m c | s2 s8 d:m e4:m | s4. d:m7/g f4/g |
  c2 s8 d:m e:m f | s2 s8 e:m d:m c | s2 s8 d:m e:m g:7 |
  s4. c8 s2 | s2. c4:7 | % 4a
  f2 s8 e:m d:m c | s d:m/c c4. d8:m e4:m |
  s4. d8:m7/g s2 | c s8 d:m c:7/e f | s2 s8 e:m d:m c |
  s2 s8 d:m c/e g:7 | s4. c8. d:m/c c8 d:m/g | c2 s8 d:m c:7/e f | % 5a
  s8 bes/f f4. e8:m d:m c | s2 s8 d:m e4:m | s4. d:m7/g s4 |
  c2 s8 d:m c:9/e f | s bes/f f4. e8:m d:m c | s2 s8 d:m c/e g:7 |
  s4. c8 s2 | c1:5 | s | % 6a
  c4. d8:m/c c4. g8:7 | s4. c8 s2 | c1:5 |
  s1 | c4. d8:m/c c4. g8:7 | s4. c8 s2 |
  s2. c4:7 | f2 s8 e:m d:m c | d4:m/c c2. | % 7a
  e4.:m d8:m7/g s2 | c s8 d:m c:9/e f |
  s2 s8 e:m d:m c | s2 s8 d:m c/e g:7 | s4. c8 s2 |
  \*5{d4.:m/c c8 s2 |} d4.:m/c c f4 | % 8
  c2/e f | c/g gis:dim7 | a2..:m fis8:m7.5- | % 9a
  s2 f4:m6 d:m7.5- | c8/g c/f c/e a4.:m d4:m7 |
  c2/g d4:m7/g g:7 | c2 s8 d:m e:m f | % 10a
  s8 g f2/a g4 | r1 | c |
}

dynamicsSolo = {
  \override DynamicTextSpanner.style = #'none
}

solo = \relative {
  \global
  R1*9 |
  R1*9 | % 2
  R1*9 |
  R1*7 |
  R1*9 | % 5
  R1*9 |
  R1*8 |
  r2^\markup{SOLO \italic "ad lib."} r8 g'16 a c8 a16 c(~ | % 8a
  c a g4.) r8 g16 g a8 c | d4 8(c~8) g a c |
  r2 r8 g a c | 2 r8 e16 d c8 a16 c~ | 2. r4 |
  R1*3 | % 9a
  r8 e d c8 4 d | c1 |
  r8 c16 c c(a g8~2) | r4 c8 a c4 d8 e(~ | % 10a
  e8. d16 c4) r d | 8(e4.~2~ | 1) |
}

wordsSolo = \lyricmode {
  If you need a friend, % 8a
  if you need some -- bod -- y
  just call me.
  Just lean on me. % 8b
  We can work it out.
  You got to lean on me. % 9b
  Yes, we can. % 10a
  We shall o -- ver -- come some day!
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
  s1*2 s1\mf | s1*3 | s1 s\< s2\! s\> |
  s2\mf s\< s1\f s | s s\> s\mf | s2 s-\markup\italic rit. s1*2 | % 2
  s1*2 s1\mp | s1*3 | s1*3 |
  s2 s8 s4.\mf s1 | s s2 s4.\< s8\f | s1 s2 s\mf s1 |
  s1*3 | s1 s2 s4.\<s8\f s2 s\> | s\! s\mf s1*2 | % 5
  s1*2 s2. s4\f | s1 s2. s4\mf s1 | s2. s4\f s1*2 |
  s1\mf s s2 s8 s4.\< | s1\f s2 s\mf | s1*3 |
  s1\mp s s | s2..\< s8\! s1\mf s2 s\< | % 8
  s1\f s1*2 | s1*2 |
}

soprano = \relative {
  \global
  R1*2 | g'4^\markup\italic "We Shall Overcome" g a a |
  g4.(f8 e4.) r8 | g4 g a a | g4.(f8 e4.) r8 |
  g4 g a b | c2 d | b( \tuplet 3/2 {a4 b a} |
  g4) r a(b) | c2 b4 a | g4.(f8 e4.) r8 | % 2a
  a2 g4 f | e2.(f4) \breathe | g4 g c, f |
  e2 d | c4. r8 c8(d e f~ | 4.) r8 f(e d c~ |
  c4.) r8 c(d e b~ | 4. c8~4) r | c2^\markup\italic "Lean on Me" 8 d e f~ | % 3a
  f4 r f16 e8. d8 c~ | 4 r c16 d8. e8 8~( | 4 d8) 8~4 r |
  c4 r c8 d e f~ | 4 r f8e d c~ | 4 r c8 d e b~ |
  b4. c8~8 e' d c~ | 4 r e8 8 d d( | % 4a
  c4) r8. f,16 c'8 b a g~ | 4 r c8 d e e~ |
  e4 d8 8(~16 ees d8 c4) | c r d8 e d d( | c d) r8. a16 c8 b a g~ |
  g4. e'8 d c c b(~ | 4 d8) c~4 r | e r e8 e d c(~ | % 5a
  c8 d) r4 c16 b8. a8 g~ | 4 r c8 d e e(~ | 4 d8) d(~d e16 d c4) |
  c4 r d8 e d c(~ | c d) r4 c8 b a g~ | 4 r c8 d e b(~ |
  b4 c8) 8~8 r g16^\markup\italic unis. ^\markup\italic "with energy!" a8. | c8 r c a16 g(a8) c4 a8 | f g a c~c r e16^\markup\italic div. d8. | % 6a
  e4 8 d c4 8 b8(~ | 4 d8) c~8 r g16^\markup\italic unis. a8. | c8 r c8. 16 a8 c4 a8 |
  f8 g a c~8 r e16^\markup\italic div. d8. | e4 8 d c4 8 b(~ | 4 d8) c~4 r |
  e4 r e8 d8 8 16(c~ | 8 d) r4 c8 b a8 16(g~ | 4) r c8 d e4 | % 7a
  e4~8 8(~16 ees d8 c a16 g) | c4 r e8 d8 8 16(c~ |
  c8 d) r4 c8 b a g~ | 4 r c8 d e b(~ | 4 d8) c~4 r |
  \*2{f,4(e8) 8~4. r8 |} \*2{a4(g8) 8~4. r8 |} % 8a
  <a d>4(<g c>8) q~4. r8 | <a d>4(<g c>8) 8~4 <c f> |
  <c g'>4 4 c <c f> | <c e>4. r8 <b d>2 | c2(~8 d c <c e>~ | % 9a
  <c e>2) r4 <c f> | <c g>8 8 r c~4 <c f> |
  <c e>4. r8 d(c16 a g4) | c1~ | % 10a
  c2 r4 <b d> | <d g>8(~<e g>4.~2~ | 1)
  \bar "|."
}

wordsA = \lyricmode {
  We shall o -- ver -- come.
  We shall o -- ver -- come.
  We shall o -- ver -- come some day:
  Oh, deep in my heart.
  I do be -- lieve,
  We shall o -- ver -- come some day.
  Oo oo oo

  Some -- times in our lives, % 3a
  we all have pain,
  we all have sor -- row.
  But, if we are wise,
  we know that there’s
  al -- ways to -- mor -- row.
  Lean on me when you’re not strong % 4a
  and I’ll be your friend.
  I’ll help you car -- ry on,
  for it won’t be long
  till I’m gon -- na need
  some -- bod -- y to lean on. % 5a
  Please swal -- low your pride
  if I have faith
  you need to bor -- row.
  For no one can fill those of your needs
  that you won’t let show.
  You just call on me, broth -- er, % 6a
  when you need a hand.
  We all need some -- bod -- y to lean on.
  I just might have a prob -- lem that you’ll un -- der -- stand.
  We all need some -- bod -- y to lean on.
  If there is a load you have to bear % 7a
  that you can’t car -- ry,
  I’m right up the road.
  I’ll share your load if you just call me.
  \*6 { Call me. } % 8a
  Yes, we shall o -- ver -- come some day.
}

wordsB = \lyricmode {
  Yes, we shall o -- ver -- come some day. % 9b
  some day!
}

wordsWomen = { \wordsA \wordsB }
wordsMen   = \lyricmode { \wordsA You got to lean on me \wordsB }

wordsMidi = \lyricmode {
  "We " "shall " o ver "come. "
  "\nWe " "shall " o ver "come. "
  "\nWe " "shall " o ver "come " "some " "day: "
  "\nOh, " "deep " "in " "my " "heart. "
  "\nI " "do " be "lieve, "
  "\nWe " "shall " o ver "come " "some " "day. "
  "\nOo " "oo " "oo "

  "\nSome" "times " "in " "our " "lives, " % 3a
  "\nwe " "all " "have " "pain, "
  "\nwe " "all " "have " sor "row. "
  "\nBut, " "if " "we " "are " "wise, "
  "\nwe " "know " "that " "there’s "
  "\nal" "ways " to mor "row. "
  "\nLean " "on " "me " "when " "you’re " "not " "strong " % 4a
  "\nand " "I’ll " "be " "your " "friend. "
  "\nI’ll " "help " "you " car "ry " "on, "
  "\nfor " "it " "won’t " "be " "long "
  "\ntill " "I’m " gon "na " "need "
  "\nsome" bod "y " "to " "lean " "on. " % 5a
  "\nPlease " swal "low " "your " "pride "
  "\nif " "I " "have " "faith "
  "\nyou " "need " "to " bor "row. "
  "\nFor " "no " "one " "can " "fill " "those " "of " "your " "needs "
  "\nthat " "you " "won’t " "let " "show. "
  "\nYou " "just " "call " "on " "me, " broth "er, " % 6a
  "\nwhen " "you " "need " "a " "hand. "
  "\nWe " "all " "need " some bod "y " "to " "lean " "on. "
  "\nI " "just " "might " "have " "a " prob "lem " "that " "you’ll " un der "stand. "
  "\nWe " "all " "need " some bod "y " "to " "lean " "on. "
  "\nIf " "there " "is " "a " "load " "you " "have " "to " "bear " % 7a
  "\nthat " "you " "can’t " car "ry, "
  "\nI’m " "right " "up " "the " "road. "
  "\nI’ll " "share " "your " "load " "if " "you " "just " "call " "me. "
  \*6 { "Call " "me. " } % 8a
  "\nYes, " "we " "shall " o ver "come " "some " "day. "
  "\nYou " "got " "to " "lean " "on " "me "
  "\nYes, " "we " "shall " o ver "come " "some " "day. " % 9b
  "\nsome " "day! "
}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
  s1*2 s1\mf | s1*3 | s1 s\< s2\! s\> |
  s2\mf s\< s1\f s | s s\> s\mf | s2 s-\markup\italic rit. s1*2 | % 2
  s1*2 s1\mp | s1*3 | s1*3 |
}

alto = \relative {
  \global
  R1*2 | e'4 e f f |
  e4.(d8 c4.) r8 | e4 e f f | e4.(d8 c4.) r8 |
  e4 e f e | a2 fis | g2(\tuplet 3/2 {f4 g f} |
  d4) r f(g) | 2 4 f | e4.(d8 c4.) r8 | % 2a
  f2 d4 d | c1 \breathe | e4 e c c |
  c2 b | g4. r8 c(d e f~ | 4.) r8 f(e d c~ |
  c4.) r8 c(d e b~ | 4. c8~4) r | c2 8 d e f~ | % 3a
  f4 r f16 e8. d8 c~ | 4 r c16 d8. e8 8~( | 4 d8) 8~4 r |
  c4 r c8 d e f~ | 4 r f8 e d c~ | 4 r c8 d e b~ |
  b4. c8~8 g' f e~ | 4 r g8 g g f~ | % 4a
  f4 r8. f16 8 g a g~ | 4 r g8 f g g~ |
  g4 f8 f~2 | g4 r g8 a bes a~ | 4 r8. 16 f8 g f e~ |
  e4. g8 e f g f~ | 4. g8~4 r | g r g8 f g f~ | % 5a
  f4 r f16 g8. f8 e~ | 4 r g8 f g g(~ | 4 f8) f~2 |
  g4 r g8 a bes a~ | 4 r f8 g f e~ | 4 r e8 f g f~ |
  f4. 8~8 r g16^\markup\italic unis. a8. | c8 r c a16 g(a8) c4 a8 | f g a c~c r g16^\markup\italic div. f8. | % 6a
  g4 8 f e4 8 d(~ | 4 f8) e~8 r g16^\markup\italic unis. a8. | c8 r c8. 16 a8 c4 a8 |
  f8 g a c~8 r g16^\markup\italic div. f8. | g4 8 f e4 8 d(~ | 4 f8) e~4 r |
  g4 r g8 8 8 f~ | 4 r f8 g f e~ | 4 r e8 f g4 | % 7a
  g4. f8~2 | g4 r4 8 f g f~ |
  f4 r f8 g f e~ | 4 r e8 f g f~ | 4. g8~4 r |
  \*2{d4(c8) 8~4. r8 |} \*3{f4(e8) 8~4. r8 |} % 8a
  f4(e8) 8~4 a | % 8b++
  g4 g a a | g4. r8 f2 | a1~ | % 9a
  a2 r4 aes | g8 8 r a~4 4 |
  g4. r8 d'8(c16 a g4) | c1~ | % 10a
  c2 r4 g | c1~ | 1 |
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
  s1*2 s1\mf | s1*3 | s1 s\< s2\! s\> |
  s2\mf s\< s1\f s | s s\> s\mf | s2 s-\markup\italic rit. s1*2 | % 2
  s1*2 s1\mp | s1*3 | s1*3 |
}

tenor = \relative {
  \global
  R1*2 | c'4 4 4 4 |
  c4.(a8 g4.) r8 | c4 c c c | 4.(a8 g4.) r8 |
  c4 c c d | e2 c | d(\tuplet 3/2 {c4 d c} |
  b4) r c(d) | c2 d4 c | 4.(a8 g4.) r8 | % 2a
  c2 b4 b | c1 \breathe | c4 c a aes |
  g2 4(f) | e4. r8 g(a b c~ | 4.) r8 c(b a g~ |
  g4.) r8 g(a b g~ | 4. 8~4) r | c,2 8 d e f~ | % 3a
  f4 r f16 e8. d8 c~ | 4 r c16 d8. e8 8~( | 4 d8) 8~4 r |
  c4 r c8 d e f~ | 4 r f8 e d c~ | 4 r c8 d e b~ |
  b4. c8~8 c' a g~ | 4 r c8 c bes a~ | % 4a
  a4 r8. c16 8 e d c~ | 4 r e8 d b b~ |
  b4 c8 8~2 | e4 r e8 f c c~ | 4 r8. c16 a8 b c c~ |
  c4.  8 g a c d~ | 4. e8~4 r | c r c8 c bes a~ | % 5a
  a4 r a16 b8. c8 8~ | 4 r e8 d b b(~4 c8) c~2 |
  e4 r e8 f c c~ | 4 r a8 b c c~ | 4 r g8 a c d~ |
  d4. e8~8 r g,16^\markup\italic unis. a8. | c8 r c a16 g(a8) c4 a8 | f g a c~c r c16 a8. | % 6a
  c4 8 a g4 8 8~ | 4. 8~^\markup\italic div. g r g16^\markup\italic unis. a8. | c8 r c8. 16 a8 c4 a8 |
  f8 g a c~8 r c16 a8. | c4 8 a g4 8 8~ | 4. 8^\markup\italic div. ~4 r |
  c4 r c8 8 bes a~ | 4 r a8 b c c~ | 4 r g8 a c4 | % 7a
  b4. c8~2 | e4 r c8 c bes a~ |
  a4 r a8 b c c~ | 4 r g8 a c d~ | 4. e8~4 r |
  \*2{a,4(g8) 8~4. r8 |} \*3{d'4(c8) 8~4. r8 |} % 8a
  d4(c8) 8~4 c | % 8b++
  c4 c c c | 4. r8 d2 | e8 c c a c(d) e e~ | % 9a
  e2 r4 d | e8 8 r e8~4 d |
  c4. r8 d(c16 a g4) | c1~ | % 10a
  c2 r4 d | <<{\vo g1~1} \new Voice {\vth d8(e4.~2~ | 1)}>> |
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
  s1*2 s1\mf | s1*3 | s1 s\< s2\! s\> |
  s2\mf s\< s1\f s | s s\> s\mf | s2 s-\markup\italic rit. s1*2 | % 2
  s1*2 s1\mp | s1*3 | s1*3 |
}

bass = \relative {
  \global
  R1*2 | c4 c f f |
  c2~4. r8 | c4 c f f | c2~4. r8 |
  c4 c f gis | a2 d, | g(d |
  g4) r g(f) | e2 f4 f | c2~4. r8 | % 2a
  f2 g4 gis | a2(aes) \breathe | g4 g e d |
  g,2 2 | c4. r8 e(f g a~ | 4.) r8 a(g f e~ |
  e4.) r8 e(f g f~ | 4. e8~4) r | c2 8 d e f~ | % 3a
  f4 r f16 e8. d8 c~ | 4 r c16 d8. e8 8~( | 4 d8) 8~4 r |
  c4 r c8 d e f~ | 4 r f8 e d c~ | 4 r c8 d e b~ |
  b4. c8~8 c' a g~ | 4 r c,8 d e f~ | % 4a
  f4 r8. a16 8 g f e~ | 4 r c8 d e e~ |
  e4 g8 8~2 | c,4 r c8 d e f~ | 4 r8. 16 8 e d c~ |
  c4. 8 8 d e g~ | 4. c,8~4 r | c r c8 d e f~ | % 5a
  f4 r f16 e8. d8 c~ | 4 r c8 d e e(~ | 4 g8) 8~2 |
  c,4 r c8 d e f~ | 4 r f8 e d c~ | 4 r c8 d e g~ |
  g4. c,8~8 r g'16^\markup\italic unis. a8. | c8 r c a16 g(a8) c4 a8 | f g a c~c r c16 a8. | % 6a
  c4 8 a g4 8 8~ | 4. c,8~^\markup\italic div. c r g'16^\markup\italic unis. a8. | c8 r c8. 16 a8 c4 a8 |
  f8 g a c~8 r c16 a8. | c4 8 a g4 8 8~ | 4. c,8^\markup\italic div. ~4 r |
  c4 r c8 d e f~ | 4 r f8 e d c~ | 4 r c8 d e4 | % 7a
  e4. g8~2 | c,4 r c8 d e f~ |
  f4 r f8 e d c~ | 4 r c8 d e g~ | 4. c,8~4 r |
  \*5{a'4(g8) 8~4. r8 |} a4(g8) 8~4 f | % 8
  e4 e f f | g4. r8 gis2 | a8 c c a c(d) c c~ | % 9a
  c2 r4 aes | g8 g r a~4 d, |
  g4. r8 d'(c16 a g4) | c1~ | % 10a
  c2 r4 g | c1~ | 1 |
}

pianoRHone = \relative {
  \global
  <g c e g>4 q <f a c> <aes c d f> |
  <g c e>8 <g' g'>16 16 4 \vo <f, g d'>2 | \ov <g c e g>4 4 <a c f a> q |
  <g c e g>4. <b d f>8 <g c e> <g' c e>16 <a d f> <g c e>8 <f a d> | % 1b
  <e g c>4 <g, c e g> <a c f a> q |
  <g c e g>4. <a d f>8 <g c e>4 16-- <a d f>-. <c e g>-. <d f a>-. |
  <c e g>4 g16 c e g <a, c f a>4 <d e gis b> | % 1c
  <c e a c>4 q <d fis a d>8 \tuplet 3/2 {<d' d'>16 16 16} 4 |
  <d, g b>4 b16 d g b \tuplet 3/2 {<c f a>4 <d g b> <c f a>} |
  <g, b d g>8 16 16 8 8 <a c f a>4 4 | % 2a
  <c e g c>8 <c' c'>16 16 4 <d, g b>4 <c f a> |
  <g c e g>4. <a d f>8 <g c e>4 g16 c e g |
  <a, c f a>8 <f' a c> <d g b> <c f a> <b d g>4 <b d f> | % 2b
  <a c e>8 <e' e'>16 16 4 <aes, c e>4 <aes c d f> |
  <g c e g>4 q <e a c> <aes c d f> |
  <g c e>8 <g' g'>16 16 4 \vo <b, d>2 \ov | % 2c
  <e, g c>2 8-- <f a d>-. <g b e>-. <a c f>~ |
  q2 8-- <g b e>-. <f a d>-. <e g c>~ |
  q8 <c' f a>8-. <c e g>4 <e, g c>8-- <f a d>-. <g b e>-. <d f b>~ | % 3a
  q4. <e g c>8~2 | q2 8-- <f a d>-. <g b e>-. <a c f>~ |
  q2 q8-- <g b e>-. <f a d>-. <e g c>~ | % 3b
  q2 8-- <f a d>-. <g b e>-. q~ |
  \vo e'4 8 \ov <f, a c d>~4 <a c f>4 |
  <g c e>2 <e g c>8-- <a c d>-. <g b e>-. <a c f>~ | % 3c
  q2 8-- <g b e>-. <f a d>-. <e g c>~ |
  q2 8-- <f a d>-. <g b e>-. <f g b>~ |
  q4. <e g c>8~2 | % 4a
  <c' e g c>8. <c e g>16~16 16 <d f a>8-. <c e g>4 <e g bes c> |
  <c f a c>4~16 c f a q8-- <e g b>-. <d f a>-. <c e g>~ | % 4b
  q8 <a' d f>-. <g c e>4 <e g c>8-- <f a d>-. <g b e>-. q~ |
  q8 g d' <f, a c d>~8 g16 a c d c8 | % 4c
  <g c e>4 <c, e g> q8-- <d f a>-. <e g bes d>-. <c f a c>~ |
  q4~16 c f a <c, f a c>8-- <e g b>-. <d f a>-. <c e g>~ |
  q8 <g' c e>16 <a d f> <g c e>8-. <e g c>-. <c e g>-- <d f a>-. <e g c>-. <d f g b>~ | % 5a
  q4. <c e g c>8~16 <f a d>8 16 <e g c>8-. <d f a>-. |
  <c e g>8 g'16 a <c, c'>4 <g c e>8-- <a d f>-. <bes e g>-. <c f a>~ |
  q8 <f bes d>-. <f a c>4 <c f a>8-- <b e g>-. <a d f>-. <g c e>~ | % 5b
  q2 <c e g c>8-- <d f a d>-. <e g b e>-. 8~ |
  q8 e g <f a c d>~8 <c c'>16 16~16 16 8 |
  <c e g c>2 <e g d'>8-- <f a e'>-. <e g bes d>-. <c f a c>~ | % 5c
  q8 <f bes d> <f a c>4 <c f a>8-- <b e g>-. <a d f>-. <g c e>~ |
  q8 <c c'>16 16~16 16 c8 <e g c>-- <f a d>-. <g c e>-. <d f g b>~ |
  q8 f g <c, e g c>8~4 g'16 a8. | <c, g' c>8 r r4 r2 | % 6a
  r8 q r4 r8 q r4 |
  r8 <g' c e> q <f a d> <e g c> r r <d f b>~ | % 6b
  q4. <e g c>8~4 g16 a8. | <c, g' c>8 r r4 r2 |
  r8 q r4 r8 q r4 | r8 <g' c e>8 8 <f a d> <e g c> r r <d f g b>~ | % 6c
  q4 <f b d>8 <e g c>~2 |
  <c e g c>8. <c e g>16~16 16 <d f a>8 <c e g>4 <e g bes c> | % 7a
  <c f a c>4~16 c f a q8-- <e g b>-. <d f a>-. <c e g>~ |
  q8 <a' d g> <g c e>4 <e g c>8. 16~8 8 |
  <g b e>8 g b <f a c d>~8 g16 a c d c8 | % 7b
  <g c e>4 <c, e g> <g' c e>8-- <f a d>-. <e g bes d>-. <c f a c>~ |
  q4~16 c f a q8-- <e g b>-. <d f a>-. <c e g>~ | % 7c
  q8 <g' c e>16 <a d f> <g c e>8-. <f a d>-. <e g c>-- <d f a>-. <e g c>-. <d f g b>~ |
  q4. <c e g c>8~2 |
  \*4{<d f a>4. <c e g>8~2 |} % 8a
  <d f a>4. <c e g>8~8 <c c'>16 16 8 8 | <d f a d>4. <c e g c>8~4 <f a c f> | % 8b+
  <g c e g>4 4 <c, f a c> <f a c f> | % 9a
  <e g c e>8. <e g c>16~16 <f a d> <g c e>8 <d f gis b d>4 <b d f b>16 <c c'> <d d'>8 |
  <c e a c>8 <c c'> q a' <c, e a c> <d d'> <e e'> <e a c e>~ |
  q4 <a c e a>16 <b b'> <c c'>8 <c f aes c>4 <f, aes c f> | % 9b
  <g c e g>8-- q-. r <c, e a c>->~4 <f a c f> |
  <e g c e>8 <c c'>16 16~16 16 8 <f a c d>4 <f g b d> | % 10a
  <c e g c>2 <g c e>8-- <a d f>-. <b e g>-. <c f a>->~ |
  q8 <d g b> <c f a c>4-> q-> <d g b d>-> | % 10b
  r2 r8 g16 a c a g8 | <g c e g>1-> |
}

pianoRHtwo = \relative {
  \global \vt
  s1 | s2 c'4 b | s1*7 |
  s1*6 | s2 g4 f | s1*2 | % 2
  s1*4 | s2.. \once\hideNotes <g b>8~ | 4. s8 s2 | s1*3 |
  s1*7 |
  s1*9 | % 5
  s1*9 |
  s1*8 |
  s1*6 | % 8
  s1*5 |
  s1*5 |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1\f s s\mf | s1*3 | s1 s\< s2\! s\> |
  s2\mf s\< s1\f s | s s\> s\mf | s2 s-\markup\italic rit. s1*2 | % 2
  s1 s2\> s\mp s1 | s1*3 | s1*3 |
  s1 s\mf | s s2 s4.\< s8\f | s1 s2\> s\mf s1 |
  s1*3 | s1 s2 s4.\<s8\f s2 s\> | s\! s\mf s1*2 | % 5
  s2. s4-\markup\italic "with energy!" s1*2 | s1 s2. s4\mf s1 | s s\f s2 s8 s4.\> |
  s1\mf s s2 s\< | s1\f s2\> s\mf | s1*3 |
  s1\mp s1*2 | s1\< s\mf s2 s\< | % 8
  s1\f s1*2 | s1*2 |
  s1 s2.. s8\< | s1 | s2\! s8 s8\ff s4-\markup\italic rit. | s1 |
}

pianoLHone = \relative {
  \global
  <e,, e'>4. <d d'>16 <e e'> <f f'>4 <d d'> |
  \grace {c'16 d} <g, g'>4. 8 4. 8 | <c c'>4. d16 e <f, f'>4. 8 |
  <c' c'>8. g'16 q2~8 g | q4. d16 e <f, f'>4. 8 | <c' c'>8. g'16 q2. | % 1b
  q4 4 <f f'> <e e'> | <a a'>4. <e e'>8 <d d'>4. 8 | % 1c
  <g g'>4 <g, g'> <d' d'> q |
  <g d'>4 <g, g'> <g' g'> <f f'> | <e e'>4. 8 <f f'>4. 8 | % 2a
  <c c'>8. g'16 q2 4 |
  <f, f'>2 <g g'>4 <gis gis'> | <a a'>4. 8 <aes aes'>4. 8 | % 2b
  <g g'>4. <f f'>16 <g g'> <a a'>4 <d, d'> |
  <g g'>4. 8 2 | <c c'> c'8-- d-. e-. <f, f'>~ | 2 f8-- e-. d-. c~ | % 2c
  c4. g'8 c-- d-. e-. g,~ | 8 8 a c~4. g16 a | c,4 c' c,8-- d-. e-. f~ | % 3a
  f8 c' f4 f,8-- e-. d-. c~ | 8 g'16 a c4 c,8-- d-. e-. e~ | 4. g8~4 16 a c8 |
  c,4 c' c,8-- d-. e-. f~ | 8 c'16 d e4 f,8-- e-. d-. c~ | 4 c' c,8-- d-. e-. g~ |
  g8g a c~4. g16 a | c,4 c'8. 16 c,8. 16 c'4 | % 4a
  f,8 c'16 d f4 f,8-- e-. d-. c~ | 4. g'16 a c8-- d,-. e-. e~ |
  e4. <g f'>8~8 g'16 a c d c8 | % 4c
  c,,8. 16 c'8 g16 a c,8-- d-. e-. f~ | f c'16 d f4 f,8-- e-. d-. c~ |
  c4. g'8 c,-- d-. e-. f~ | f f a c~4. g8-. | c,4. c'8 c,-- d-. e-.  f~ | % 5a
  f4. c16 d f8-- e-. d-. c~ | c g'16 a c8 a16 g c,8-- d-. e-. e~ | % 5b
  e4. <g f'>8~4 g,4 |
  c8 16 c' r c c,8 8-- d-. e-. f~ | 4. c16 d f8-- e-. d-. c~ | % 5c
  c4 c' c,8-- d-. e-. g~ |
  g4. <c, c'>8~4. g'16 a | \*2{c,8 r r c' r c g16 a c8 |} % 6a
  c,8 r r c c' r r g~ | g8. 16 r8 c,~4. g'16 a | % 6b
  \*2{c,8 r r c' r c g16 a c8 |}
  c,8 r r c c' e, f g~ | 4. c8~8 a'16 g e d c a | % 6c+
  c,4 c'8. 16 c,8. 16 c'4 | f,8 c'16 d f4 f,8-- e-. d-. c~ | % 7a
  c4. g'16 a c4 c, |
  <e e'>4. <g f'>8~8 g'16 a c d c8 | c,,8. 16 c'8 g16 a c,8-- d-. e-. f~ | % 7b
  f8 c'16 d f4 f,8-- e-. d-. c~ | 4. g'8 c,-- d-. e-. g~ | % 7c
  g8 g a c~4. g16 a |
  c4 c,~8 g'16 a c8 d | c4 c,~8 g' g16 a c8 | c c, c c'~c g16 a c d c8 | % 8a
  c8 c, c c'~c c g16 a c8 | c c, c c' <c, c'>4 4 | % 8b
  8 c c' q~16 <b, b'> <a a'> <g g'> <f f'>4 |
  <e e'>4. 8 <f f'>4. 8 | g g'8 4 gis,8 gis'4. | % 9a
  <a, a'>4. e'8 <a a'>4 <g g'>8 <fis fis'>~ |
  q4 <fis' a c e> <f aes c d> <d, d'> | % 9b
  <g, g'>8-- <f f'>-. <e e'>-. <a a'>-.~8 <b b'>16 <c c'> <d d'>4 |
  <g, g'>4 <g' g'> q <g, g'> | % 10a
  <c c'>8 g'16 a c8 a16 g <c, c'>8-- <d d'>-. <e e'>-. <f f'>->~ |
  q8 <g g'> <a a'>4-> q-> <g g'>-> | % 10b
  r2 r8 g16 a c a g8 | \ottava #-1 <c,, c'>1 |
}

pianoLHtwo = \relative {
  \global \vt
  s1*9 |
  s1*9 | % 2
  s1*9 |
  s1*7 |
  s1*9 | % 5
  s1*9 |
  s1*8 |
  s1*6 | % 8
  s1*5 |
  s1*5 |
}

#(set-global-staff-size 18)

\book {
  \paper {
    output-suffix = single
  }
  \score {
    <<
      <<
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = solo} \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics \wordsSolo
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \soprano
            \addlyrics \wordsWomen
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
            \addlyrics \wordsWomen
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsMen
          >>
        >>
        \new Staff = guitar \with {
        }
        <<
          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \soprano
            \addlyrics \wordsWomen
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
            \addlyrics {\tiny \wordsWomen}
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
            \addlyrics {\tiny \wordsWomen}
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
            \addlyrics \wordsWomen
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
            \addlyrics {\tiny \wordsWomen}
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
            \addlyrics {\tiny \wordsWomen}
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
            \addlyrics {\tiny \wordsWomen}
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
            \addlyrics {\tiny \wordsWomen}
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsMen
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \soprano
            \addlyrics \wordsWomen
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
            \addlyrics {\tiny \wordsWomen}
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
            \addlyrics {\tiny \wordsWomen}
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
            \addlyrics \wordsWomen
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
            \addlyrics {\tiny \wordsWomen}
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
            \addlyrics {\tiny \wordsWomen}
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
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsMen}
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = solo} \teeny \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
            \addlyrics {\tiny \wordsSolo}
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
            \addlyrics {\tiny \wordsWomen}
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
            \addlyrics {\tiny \wordsWomen}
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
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
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsMen
          >>
        >>
%        \new Staff = guitar \with {
%        }
%        <<
%          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
%        >>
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
    output-suffix = midi
  }
  \score {
%   \articulate
    <<
      <<
                                % solo staff
          \new Staff = solo \with {
            instrumentName = #"Solo"
            shortInstrumentName = #"Sol"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = solo} \dynamicsSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \solo
%            \addlyrics \wordsSolo
          >>
          \new DrumStaff \with {
            \override StaffSymbol.line-count = #1
            drumStyleTable = #(alist->hash-table mystyle)
            drumPitchTable = #(alist->hash-table midiDrumPitches)
            \RemoveAllEmptyStaves
          } << \DrumTrack >>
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
            \new Voice \soprano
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
%            \clef bass
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsMidi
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
          >>
        >>
        \new Staff = guitar \with {
          midiInstrument = "acoustic guitar (nylon)"
        }
        <<
          \new ChordNames { \ChordTrack }
%          \new FretBoards { \ChordTrack }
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
