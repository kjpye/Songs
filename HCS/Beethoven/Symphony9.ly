\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Symphony No. 9"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Ludwig van Beethoven"
%  arranger    = "arranger"
%  opus        = "opus"

  poet        = "Carl Reinecke"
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
}

EmptyTrack = {
  s1*5 |
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  s1*4 | s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  s1.*15 |
  s1.*11 | % 33
  s1.*2 | s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  s1*4 s1*6 | % 51
  s1*9 |
  s1*3 s1 % 53
  s1*6 |
  s1*3 | % 55a
  s1*8 |
  s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | s2.*3 |
  s2. | s1*21 |
}

TempoTrack = {
  \set Score.tempoHideNote = ##t
  \tempo "Allegro assai." 4=140
  s1*5 |
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  \set Score.tempoHideNote = ##f
  s1*4 | \tempo "Allegro assai vivace alla Marcia." 4.=84 s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  \tempo "Andante maestoso." 2=72 s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  \tempo "Adagio ma non troppr, ma divoto." 2=60 s1.*15 |
  s1.*11 | % 33
  s1.*2 | \tempo "Allegro energico, sempore ben marcato." 2.=84 s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  \set Score.tempoHideNote = ##t
  \tempo "Allegro ma non tanto." 2=120 s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  \tempo "Poco Adagio." 4=60 s1*4 \tempo "Tempo I." 4=140 s1*6 | % 51
  s1*9 |
  s1*3 \tempo "Poco Adagio." 4=60 s1 % 53
  s1*6 |
  s1*3 | % 55a
  \tempo "Poco Allegro, stringendo il tempo, sempre più Allegro." 4=140 s1*8 |
  \set Score.tempoHideNote = ##f
  \tempo "Prestissimo." 2=132 s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | \tempo "Maestoso." 4=60 s2.*3 |
  \set Score.tempoHideNote = ##t
  s2. \tempo Prestissimo 4=200 s1*21 |
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \textMark \markup\box    "8d"  s1*5
  \textMark \markup\box    "9a"  s1*5
  \textMark \markup\box    "9b"  s1*5
  \textMark \markup\box    "9c"  s1*5
  \mark     \markup\circle "D"
  \textMark \markup\box    "9d"  s1*4
  \textMark \markup\box    "10a" s1*4
  \textMark \markup\box    "10b" s1*4
  \textMark \markup\box    "10c" s1*5
  \textMark \markup\box    "11a" s1*5
  \textMark \markup\box    "11b" s1*6
  \mark     \markup\circle "E"
  \textMark \markup\box    "12a" s1*4
  \textMark \markup\box    "12b" s1*5
  \textMark \markup\box    "13a" s1*3
  \mark     \markup\circle  F    s1
  \textMark \markup\box    "13b" s1*4
  \textMark \markup\box    "13c" s1*4
  \textMark \markup\box    "14a" s1*4
  \textMark \markup\box    "14b" s1*3
  \mark     \markup\circle  G
  \textMark \markup\box    "15a" s1*3
  \textMark \markup\box    "15b" s1*3
  \textMark \markup\box    "16a" s1*4
  \textMark \markup\box    "16b" s1*4
  \textMark \markup\box    "17a" s1*4
  \textMark \markup\box    "17b" s2.*8
  \textMark \markup\box    "17c" s2.*6
  \textMark \markup\box    "17d" s2.*6
  \textMark \markup\box    "18a" s2.*6
  \textMark \markup\box    "18b" s2.*2
  \mark     \markup\circle  H    s2.*4
  \textMark \markup\box    "18c" s2.*6
  \textMark \markup\box    "18d" s2.*6
  \textMark \markup\box    "18e" s2.*6
  \textMark \markup\box    "18f" s2.*6
  \textMark \markup\box    "19a" s2.*4
  \mark     \markup\circle  I    s2.*2
  \textMark \markup\box    "19b" s2.*6
  \textMark \markup\box    "19c" s2.*6
  \textMark \markup\box    "19d" s2.*6
  \textMark \markup\box    "20a" s2.*6
  \textMark \markup\box    "20b" s2.*6
  \textMark \markup\box    "21a" s2.*6
  \textMark \markup\box    "21b" s2.*2
  \mark     \markup\circle "K"   s2.*3
  \textMark \markup\box    "22a" s2.*6
  \textMark \markup\box    "22b" s2.*6
  \textMark \markup\box    "22c" s2.*6
  \textMark \markup\box    "22d" s2.*6
  \textMark \markup\box    "22e" s2.*6
  \textMark \markup\box    "22f" s2.*6
  \textMark \markup\box    "23a" s2.*5
  \textMark \markup\box    "23b" s2.*6
  \textMark \markup\box    "23c" s2.*5
  \textMark \markup\box    "23d" s2.*5
  \textMark \markup\box    "23e" s2.*2
  \mark     \markup\circle "L"   s2.*3
  \textMark \markup\box    "23f" s2.*6
  \textMark \markup\box    "24a" s2.*5
  \textMark \markup\box    "24b" s2.*5
  \textMark \markup\box    "24c" s2.*5
  \textMark \markup\box    "24d" s2.*8
  \textMark \markup\box    "24e" s2.*9
  \textMark \markup\box    "24f" s2.*9
  \mark     \markup\circle M
  \textMark \markup\box    "25a" s2.*6
  \textMark \markup\box    "25b" s2.*6
  \textMark \markup\box    "26a" s2.*6
  \textMark \markup\box    "26b" s2.*6
  \textMark \markup\box    "27a" s2.*6
  \textMark \markup\box    "27b" s2.*6
  \textMark \markup\box    "28a" s2.*6
  \textMark \markup\box    "28b" s2.*6
  \textMark \markup\box    "28c" s2.*4 |
  \textMark \markup\box    "29a" s2 s1.*7
  \textMark \markup\box    "29b" s1.*4
  \textMark \markup\box    "30a" s1.*4
  \textMark \markup\box    "30b" s1.
  \mark     \markup\circle  N    s1.*7
  \textMark \markup\box    "31a" s1.*5
  \textMark \markup\box    "31b" s1.*4
  \textMark \markup\box    "32a" s1.*7
  \textMark \markup\box    "32b" s1.*8
  \textMark \markup\box    "33a" s1.*8
  \textMark \markup\box    "33b" s1.*3
  \textMark \markup\box    "34a" s1.*2
  \textMark \markup\box    "34b" s2. s1.*3
  \textMark \markup\box    "35a" s1.*4
  \textMark \markup\box    "35b" s1.*4
  \textMark \markup\box    "36a" s1.*4
  \textMark \markup\box    "36b" s1.
  \mark     \markup\circle  O    s1.*3
  \textMark \markup\box    "37a" s1.*4
  \textMark \markup\box    "37b" s1.*4
  \textMark \markup\box    "38a" s1.*4
  \textMark \markup\box    "38b" s1.*4
  \textMark \markup\box    "39a" s1.*3
  \mark     \markup\circle  P    s1.
  \textMark \markup\box    "39b" s1.*4
  \textMark \markup\box    "40a" s1.*4
  \textMark \markup\box    "40b" s1.*4
  \textMark \markup\box    "41a" s1.*3
  \mark     \markup\circle  Q    s1.
  \textMark \markup\box    "41b" s1.*3
  \textMark \markup\box    "42a" s1.*3
  \textMark \markup\box    "42b" s1.*5
  \textMark \markup\box    "43a" s1.*4
  \textMark \markup\box    "43b" s1.*4
  \textMark \markup\box    "44a" s1.
  \mark     \markup\circle  R    s1.*4
  \textMark \markup\box    "44b" s1.*5
  \textMark \markup\box    "45a" s1.*5
  \textMark \markup\box    "45b" s1.*7
  \textMark \markup\box    "46a" s1.*6
  \textMark \markup\box    "46b" s1.*6
  \textMark \markup\box    "47a" s1*4
  \textMark \markup\box    "47b" s1*5
  \textMark \markup\box    "47c" s1*5
  \textMark \markup\box    "47d" s1*5
  \textMark \markup\box    "48a" s1*5
  \textMark \markup\box    "48b" s1*4
  \textMark \markup\box    "48c" s1*4
  \mark     \markup\circle  S
  \textMark \markup\box    "49a" s1*7
  \textMark \markup\box    "50a" s1*4
  \textMark \markup\box    "50b" s1*4
  \textMark \markup\box    "51a" s1*4
  \textMark \markup\box    "51b" s1*6
  \textMark \markup\box    "52a" s1*5
  \textMark \markup\box    "52b" s1*4
  \textMark \markup\box    "53a" s1*4
  \textMark \markup\box    "54a" s1*3
  \textMark \markup\box    "54b" s1*3
  \textMark \markup\box    "55a" s1*3
  \textMark \markup\box    "55b" s1*8
  \textMark \markup\box    "55c" s1*6
  \textMark \markup\box    "56a" s1*6
  \textMark \markup\box    "56b" s1*6
  \textMark \markup\box    "57a" s1*6
  \textMark \markup\box    "57b" s1*5
  \textMark \markup\box    "58a" s1*6
  \textMark \markup\box    "58b" s1
  \mark     \markup\circle  T    s1*4
  \textMark \markup\box    "59a" s1*5
  \textMark \markup\box    "59b" s1*5
  \textMark \markup\box    "60a" s1*5
  \textMark \markup\box    "60b" s1*5
  \textMark \markup\box    "61a" s1*5
  \textMark \markup\box    "61b" s2.*3
  \textMark \markup\box    "62a" s2. s1*3
  \textMark \markup\box    "62b" s1*6
  \textMark \markup\box    "62c" s1*6
  \textMark \markup\box    "62d" s1*6
}

dynamicsSopSolo = {
  \override DynamicTextSpanner.style = #'none
}

sopranosolo = \relative {
  \global
  R1*5
  R1*19 | % 9
  R1*8 | R1*4 | d''4^\markup\bold "Soprano solo." d e fis |
  fis4 e d cis | d d e fis | e4. d8 2 | e4 e fis d | e fis8(g) fis4 d | % 11a
  e4 fis8(g) fis4 e | d e a, fis'~ | 4 4 g a | a g fis e | d d e fis | e4. d8 2 |
  R1*9 |
  R1*10 | r2 r8 d(e fis~ | 8 e) d(e) g(fis) e(d) | % 13
  fis8(e) d(e) g(fis) e(d) | fis(e) d(e) g(fis) 8(e) | e(d) d(e) a,4 fis'(~ | 8 g) e(fis) g(a) b(a) | % 14a
  a8(g) b(g) fis(e) g(e) | e(d) cis(d) fis(e g) fis | 8(e4) a,8 d2 |
  R1*6 | % 15
  R1*8 |
  R1*4 \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  d1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsSopSolo = \lyricmode {

}

dynamicsAltoSolo = {
  \override DynamicTextSpanner.style = #'none
}

altosolo = \relative {
  \global
  R1*5
  R1*19 | % 9
  R1*8 |
  fis'4^\markup\bold "Alto solo." 4 g a | a g fis e | d d e fis | 4. e8 2 | fis4 4 g a |
  a4 g fis e | d fis g a | g4. fis8 8(a g fis) | e4 a a fis8(a) | 4 4 4 g8(fis) | % 11a
  e8(cis') d(e) cis4 4 | b gis a a~ | a a a a | a a a a | a fis g a | g4. fis8 2 |
  R1*9 |
  R1*6 | r2 g8(fis a g | fis g) gis(a) gis(a) b(a) | % 13ab
  a8(g) b(g) fis(e) g(e) | d(e) fis(g) a(b) cis(d) | d(cis) b(cis) d(a) g(fis | e4) a a a |
  a4 a a cis8(d) | d(cis) b(cis) e(d) d(cis) | cis(d) b4 a a~ | a a d, d | % 14a
  d4 g g8(e') e(g,) | g(a) 4 fis8(g4) a8 | d(cis4) d8 2 |
  R1*6 | % 15
  R1*8 |
  R1*4 \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsAltoSolo = \lyricmode {
}

dynamicsTenorSolo = {
  \override DynamicTextSpanner.style = #'none
  s1*4
}

tenorsolo = \relative {
  \global
  R1*5 |
  R1*19 | % 9
  R1*8 |
  d'4^\markup\bold "Tenor solo." d e fis | fis e d cis | fis4 4 g8(fis) e(d) | 4. cis8 4(a8 g) | fis4 a a a8(d) |
  cis8(d) e(fis) g(a,) b(g) | fis4 d' d cis8(b) | cis4. d8 8(fis e d) | cis4 4 d d8(fis) | cis4 d8(e) d4 e8(d) | % 11a
  cis8(e) d(cis) 4 ais | b b cis d~ | d d e fis | fis e d cis | d a a a | cis4. d8 2 |
  R1*9 |
  R1*2 | r2 r8 a(b cis | d e) cis(d) e(fis) g(fis) | % 13a
  fis8(e) g(e) d(cis) e(g,) | fis(g) a(b) cis(d) e(fis) | fis(e) g(fis) e2 | fis4 4 4 4 |
  d4 d e e | fis8(e) d(cis) b(a) g(fis) | a(g) fis(g) fis4 a( | d8 cis) b(cis) e(d) cis(d) |
  d8(cis) b(cis) e(d) cis(d) | d(e) fis(e) e(fis) 8(g) | g(fis) 8(e) a,4 d(~ | 8 e) cis(d) e(fis) g(fis) | % 14a
  fis8(e) g(e) 4 4 | 8(fis) g(a) d,(e4) fis8 | 8(g4) fis8 2 |
  R1*6 | % 15
  R1*8 |
  R1*4 \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*24 | % 18abcd
  \break d2. | R | f | f,4. g4 a8 | bes4. 4. | 4(c8) d4. |
  d4. c | 4(bes8) c4(f,8) | d'4 r8 bes4 r8 | d4 r8 bes4 r8 | f'4(f,8) a4(c8) | f4(f,8) g4(a8) |
  bes4 r8 f4 r8 | d'4 r8 bes4 r8 | f'4 r8 ees4(d8) | 4 r8 r4 r8 | c4 r8 f,4 r8 | c'4. d4(bes8) | % 19a
  c4 r8 f,4 r8 | f'2. | 4 r8 f,4 r8 | f'4. d4(c8) bes4(a8) bes4(c8) ees4.(d4 c8) |
  d4. bes4 r8 | d4. c4(bes8) | ees4. 4(f8) | g4. g | f4. f | 2.~ |
  f4. ees4(d8) | 4(c8) 4 r8 | 4 r8 f,4 r8 | c'4. d4(bes8) c4 r8 f,4 r8 | f'2.~ |
  f2.~ | f~ | 4.(g4 e8) | f2.(~ | 4 bes,8 c4 bes8 | c4 bes8 d4 bes8 | % 20a
  ees4 bes8 c4 d8 | ees4 f8 g4) r8 | f,4. g4 a8 | bes4(c8 d4 ees8 | f4.) f | 2.~ |
  f4. bes,4 r8 | R2. | R | g'4.~4 ees8 | ees(d c) ees4(c8) | c(bes a) bes4(c8) | % 21a
  <<{d8(ees f) \vo g4(a8) | bes4(f8 g4) a8} \new Voice {\vt s4. f | f(g4) a8}>> \ov | bes4. bes,4 r8 | R2.*2 |
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsTenorSolo = \lyricmode {
}

dynamicsBassSolo = {
  \override DynamicTextSpanner.style = #'none
  s1 | s1\f | s1 | s1\f | s1 |
  s1*19 | % 9
}

basssolo = \relative {
  \global
  R1^\markup\bold "Bariton Solo." | e'4 d r2 | R1 | e4(d2) a8(g) | fis4 4 g a | % 8d
  a4 g fis e | d d e fis | 4. e8 2 | fis4 4 g a | a g fis e | % 9
  d4 d e fis | e4. d8 2 | e4 e fis d | e fis8(g) fis4 d | e fis8(g) fis4 e |
  d4 e a, fis'~ | 4 4 g a | a g fis(g8) e | d4 d e fis | e4. d8 2 |
  R1*4 |
  R1*8 | d4^\markup\bold "Bariton." d d cis8(b) | a(b) cis(d) e(fis) g(e) | a4 a a a | 4. a,8 4(b8 cis) | d4 d d cis8(b) | % 10c
  a8(b) cis(d) e(fis) g(e) | a4 a a a | a a, d a'~ | 4 4 4. a,8 | a'(e) d(cis) d4. a'8 | % 11a
  a4 a ais fis | b e, a a,( | d) d d' c8(b) | a(b,) cis(d) e(fis) g(a) | fis4 d a a | a' a, d2 |
  R1*9 | % 12
  R1*2 | r2 r8 fis8(g e | fis g) e(fis) g(a) b(a) | % 13a
  a8(g) b(g) fis(e) g(e) | d(e) fis(g) a(b) cis(d) | d(cis) e(d) cis2 | d4 d d d |
  b4 b cis cis | d8(cis) b(a) g(fis) e(d) | fis(e) d(e) d(fis) e(d | a'4) a, cis8(d) e(fis) |
  a,4 a' cis,8(d) e(fis) | fis(g) a(g) g(a) a(ais) | ais(b) b(gis) a4 a,( | d) a' a a | % 14a
  b4 b d8(cis) e(cis) | d4 e8(fis) d4. 8 | 8(a4) d8 2 |
  R1*6 | % 15
  R1*8 |
  R1*4 \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsBassSolo = \lyricmode {
  Freu -- de, Freu -- de,
  Freu -- de, schö -- ner Göt -- ter -- fun -- ken,
  Toch -- ter aus E -- li -- si -- um!
  Wir be -- tre -- ten feu -- er -- trun -- ken,
  Himm -- li -- sche, dein Hei -- lig -- thum!
  Dei -- ne Zau -- ber bin -- den wie -- der,
  was die Mo -- de streng ge -- thielt,
  al -- le Men -- schen wer -- den Brü -- der,
  wo dein san -- fter Flü -- gel weilt.
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
}

soprano = \relative {
  \global
  R1*5
  R1*19 | % 9
  R1*13 |
  R1*11 | % 11
  e''4 4 fis d | e fis8(g) e4 d | e fis8(g) fis4 e | d e a, fis'~ | % 12a
  fis4 4 g a | a g fis e | d d e fis | e4. d8 2 | R1 |
  R1*12 | % 13
  R1*7 |
  \break fis8(e) d(e) g(fis) e(d) | fis(e) d(e) g(fis) e(d) | fis(e) d(e) g(fis) 8(e) | % 15a
  e8(d) d(e) a,4 fis'~( | 8 g) e(fis) g(a) b(a) | a(g) b(g) fis(e) g(e) |
  e8(d) cis(d) fis(e g) fis | 8(e4) a,8 d2 | a-. a-. | b-. b-. | % 16a
  cis2-. 2-. | d1 | gis2-. 2-. | a1 |
  r2 gis-. | a1 | r2 2 | 1\fermata \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsSop = \lyricmode {

}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
}

alto = \relative {
  \global
  R1*5
  R1*15 | e'4^\markup\bold "Chor-Alto" e fis d | e fis8(g) fis4 d | e fis8(g) fis4 e | d e a, fis'~ | % 9
  fis4 4 g a | a g fis(g8) e | d4 d e fis | e4. d8 2 | R1*9 |
  R1*11 | % 11
  \break a'4 a a a | a a a g8(fis) | a4 e fis4 4 | 4 gis a a~ | % 12a
  a a a a | a a a a | a fis g a | g4. fis8 2 | R1 \break |
  R1*12 | % 13
  R1*7 |
  a4 a a a | a a a a | d8(cis) b(cis) e(d) d(cis) | % 15a
  cis8(b) b(e,) a(g) fis(e | fis4) a a a | d, d' e g, |
  g8(fis) e(fis) d'(cis e) d | d(cis4) d8 2 | fis,2-. 2-. | g-. g-. | % 16a
  e2-. a-. | a d~ | d b-. cis1 |
  r2 b-. | cis1 | r2 a | a1\fermata \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
%  d2.*6 %%%
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsAlto = \lyricmode {
}

dynamicsTenorI = {
  \override DynamicTextSpanner.style = #'none
}

tenori = \relative {
  \global
  R1*5
  R1*19 | % 9
  R1*13 |
  R1*11 | % 11
  R1*9 |
  R1*12 | % 13
  R1*7 |
  R1*6 | % 15
  R1*8 |
  R1*4 \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  f'4 r8 f,4 r8 | f'4. d4(c8) | bes4(a8) bes4(c8) | ees4.(d4 c8) | d4. bes4 r8 | d4. bes4 r8 | % 20a
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*6 %%% find where this really should go!
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsTenorI = \lyricmode {
}

dynamicsTenorII = {
  \override DynamicTextSpanner.style = #'none
}

tenorii = \relative {
  \global
  R1*5
  R1*19 | % 9
  R1*13 |
  R1*11 | % 11
  R1*9 |
  R1*12 | % 13
  R1*7 |
  R1*6 | % 15
  R1*8 |
  R1*4 \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsTenorII = \lyricmode {
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
  s1 | s2 s\f | s1 | s2 s\f | s1 | % 8d
}

tenor = \relative {
  \global
  R1^\markup\bold "Chor-Ten." | r2 a4 a | R1 | r2 a4 a | R1 | % 8d
  R1*15 | e'4^\markup\bold Chor-Ten. e, fis d | e fis8(g) fis4 d | e fis8(g) fis4 e | d e' a, fis'~ | % 9
  fis4 fis, g a | a g fis(g8) e | d4 d' e fis | e4. d8 2 | R1*9 |
  R1*11 | % 11
  cis4 4 d fis | cis d8(e) d4 e8(d) | cis4 4 4 ais | b b cis d~ | % 12a
  d4 d e fis | fis e d cis | d a a a | cis4. d8 2 | R1 |
  R1*12 | % 13
  R1*7 |
  d8(cis) b(cis) e(d) g(fis) | d(cis) b(cis) e(d) g(fis) | d(e) fis(e) cis(d) d(e) | % 15a
  e,8(fis) fis(gis) a(e') d(cis | d e) cis(d) e(fis) g(fis) | c(b) d(b) d(cis) e(cis) |
  d4 4 4. 8 | fis(g4) fis8 2 | d-. d-. | b-. g-. | % 16a
  a2-. e'-. | fis1 | b,2-. e-. | 1 |
  r2 cis-. | fis1 | r2 a-. | f1\fermata \key bes \major \section \time 6/8 | R2.*20 | % 17
  R2.*36 |
  R2.*24 | % 19
  R2.*12 |
  R2.*11 | % 21
  R2.*36 |
  R2.*32 | % 23
  R2.*41 |
  R2.*12 | % 25
  R2.*12 |
  R2.*12 | % 27
  R2.*16 \key g \major \time 3/2 \partial 2 |
  r2 | R1.*11 | % 29
  R1.*12 \section \key f \major |
  R1.*9 \section \key bes \major | % 31
  R1.*15 |
  R1.*11 | % 33
  R1.*2 \section \key d \major \time 6/4 \partial 2. | r2. | R1.*3 |
  R1.*8 | % 35
  R1.*8 |
  R1.*8 | % 37
  R1.*8 |
  R1.*8 | % 39
  \bar "|."
}

wordsTenor = \lyricmode {
  Freu -- de, Freu -- de,
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
  s1 | s2 s\f | s1 | s2 s\f | s1 | % 8d
  s1*15 |
  s1\f | s1*4 | % 9d
  s1*13 | % 10
  s1*9 | s2. s4\f |
  s1*4 | s2 s\sf | s4 s2.\dim | s1\p | s1*2 | % 12
  s1*12 |
  s1*7 | % 14
  s1\f | s1*5 |
  s2 s\sf | s1*6 | s1\ff | % 16
  s1 | s\ff | s | s\ff | s2.*20 |
  s2.*36 | % 18
  s2.*24 |
  s2.*12 | % 20
  s2. | s\sf | s | s\sf | s2.*7 |
  s2.*36 | % 22
  s2.*32 |
  s2.*41 | % 24
  s2.\f | s2.*5 | s2.\sf | s2.*3 | s2.\sf | s2. |
  s2.*2 | s2.\sf | s2.*8 | s4. s\ff | % 26
  s2.*3 | s2.\sf | s2.*8 |
  s2.*3 | s4. s\ff | s2.*3 | s2.\sf | s2.*8 | % 28
  s2 | s1.\ff | s1 s2\sf | s1.*6 | s2 s1\f | s1.*2 |
  s1. | s\sf | s2 s1\sf | s1.\ff | s1.*7 | s1.\sf | % 30
  s1.*4 | s2 s1\sf |  s1.*4 |
  s1.*4 | s2\p\< s\> s\! | s1. | s\cresc | s | s\cresc | s | s | s\ff | s\pp | s\cresc | s | % 32
  s1.\f  | s1.\ff | s1.*2 | s1.\sf | s1.*4 | s2 s1\pp | s1. |
  s1.*2 | s2. | s1.*3 | % 34
  s1.*5 | s1.\f | s1.*2 |
  s1.*4 | s1 s4 s\ff | s1.*3 | % 36
  s1.*8 |
  s1.*8 | % 38
  s1.*8 |
  s1.*4 | s2. s\ff | s1.*3 | % 40
  s1.*7 |
  s1.*6 | s2. s\ff | s1. | % 42
  s1.*8 |
  s1. | s\p | s1.*8 | % 44
  s1.*3 | s1.\cresc | s1.*2 | s2.\f s\sf | s1.*2 | s1.\f | s2. s\p | s1. |
  s1.\< | s2. s\! | s\> s\p | s1.*4 | s4.\< s\> s2.\! | s1.\p | s1.-\markup{\italic più \dynamic p} | s1. | s2. s\pp | % 46
  s1*19 |
  s1*13 | % 48
  s1\p\cresc | s1*6 |
  s1*4 | s4 s2.\ff | s1*3 | % 50
  s4 s2\p\< s4\! | s4 s2.\p | s1*6 | s1\p\cresc | s1 |
  s1*2 | s1\f | s1*4 | s4 s2.\ff | s1 | % 52
  s1*4 |
  s1*6 | % 54
  s1*15 | s1\f | s |
  s1*12 | % 56
  s1*11 |
  s1\ff | s1*6 | s2\ff s\sf | s1*3 | % 58
  s1\ff | s | s\ff | s | s\ff | s1*5 |
  s1*10 | % 60
  s1*4 | s2 s\ff | s2 s8. s16\p | s2. | s4\f s2\sf |
  s2.\ff | s1*21 |
  \bar "|."
}

bass = \relative {
  \global
  R1^\markup\bold "Chor-Bass." | r2 a4 a | R1 | r2 a4 a | R1 | % 8d
  R1*15 \break |
  e4^\markup\bold "Chor-Bass." e fis d | e fis8(g) fis4 d | e fis8(g) fis4 e | d e a, fis'~ | % 9d
  fis4 4 g a | a g fis(g8) e | d4 d e fis | e4. d8 2 | % 10a
  R1*9 |
  R1*10 | r2 r4 a'~ |
  a4 a, a' a | a a, a' a | a a ais fis | b e, a a,( | % 12a
  d4) d d cis8(b) | a(b) cis(d) e(fis) g(e) | fis4 4 d d | a' a, d2 | R1 |
  R1*12 | % 13
  R1*7 |
  a'4 a a a | a a a a | a a, a a | % 15a
  a4 a a a( | d) d d d | d d d d |
  d4 d d'4. 8 | 8(a4) d8 2 | d-. d-. | g,-. g-. | % 16a
  a2-. a-. d1 | e,2-. e-. | a1 |
  r2 e-. | a1 | r2 a f1\fermata \section \key bes \major \time 6/8 | % 17a
  R2.*8 |
  R2.*6 |
  R2.*6 |
  R2.*36 | % 18
  R2.*24 |
  f4 r8 f4 r8 | f4. 4. | c c | ees4.(d4 c8) | bes'4. bes,4 r8 | aes'4. aes, | % 20a
  g'4 r8 g4(f8) | ees4. e4 r8 | f4 r8 f4 r8 | f2.~ | 4. 4. | a4(f8) 4 r8 |
  R2. | bes4. 4 r8 | R2. | ees4. ees,4 r8 | f4. 4. | 2.~ | % 21a
  f4. 4. | 2.~ | 4. bes,4 r8 | R2.*2 |
  R2.*36 | % 22
  R2.*23 \section \key d \major | R2.*9 |
  R2.*41 | % 24
  d'4. d | d d | a a | a b4(cis8) | d4. a | a a | % 25a
  a4.~4 8 | 4 r8 r4 r8 | d4. d | d d | g, g | g g |
  a4. a | a a | a~4 8 | d,4 r8 r4 r8 | a'4. a | a a | % 26a
  a4. a | a a | a a | ais fis | b e, | a a( |
  d4.) d | d d | g, g | g g | a a | a a | % 27a
  a4.~4 8 | d,4. r4 r8 | a'4. a | a a | a a | a a |
  a4. a | ais fis | b e, | a a( | d) d | d d | % 28a
  g,4. g | g g | a a | a a | a4.~4 8 | d,4. r4 r8 |
  R2.*4 \section \key g \major \time 3/2 \partial 2
  r2 | g1 2 | fis2-. d-. e'~ | 1 2 | d-. b-. r | c1 2 | b g1 | e'1 2 | % 29a
  d1. | r2 g, b | d d, d~( | d c) c' |
  b2 g r | a1 2 | b c1 | 1 2 | % 30a
  d1. | c2(d2.) c4 | r2 f2. 4 | 1 2 | 1 r2 | d1 c2 | c(a) g | f'1 e2 \section \key f \major |
  e2 d r | fis,1~4 4 | r a(bes2.) 4 | 1 2 | 2 1~ | % 31a
  bes2 bes(c) | 1 2 | 2.(d4) e(f) | g,2 2 r \section \key bes \major |
  R1.*4 | g1~4 4 | c,2-. c-. r | a2~2. g4 | % 32a
  d'2-. d'-. r | g,1 2 | f1 2 | bes, bes' r | c1 r2 | c,1 2 | c'1 2 | c(f,) f' |
  d1. | r2 ees2. 4 | 1 2 | 2 1 | 1 2 | R1.*3 | % 33a
  R1. | r2 a,2. 4 | 1 2 |
  a1 2 | 1 2\fermata \section \key d \major \time 6/4 \partial 2. | % 34a
  R2. | R1.*3 |
  R1.*4 | % 35a
  R1. | cis2 4 d2 e4 | 2 d4 cis2 b4 | a2 4 b2 cis4 |
  cis2 b4 a2(g4) | fis2 4 gis2 a4 | a2 g4 fis2 e4 | d2 cis4 b2 a4 | % 36a
  d2 4 2 d'4~ | 2. 2. | cis a | b b |
  a2. fis | g g | fis d | b' b | % 37a
  a2(cis4~2 b4 | a2. b2 cis4 | e,1.~ | 2 d4 d'2 a4~ |
  a1. | b2. e, | fis2 e'4 d2 cis4) | b(a2) 2. | % 38a
  ais2. fis | e' e | dis r | b b |
  b2. e, | d'2. cis | d2. r | R1. | % 39a
  a2 4 r2. | R1. | d2 a4 r2. | r e2 4 |
  b2 4 cis2(d4) | e2(fis4 gis2 e4 | b'2) a4 b2(cis4) | R1. | % 40a
  r2. b~ | b b | ais fis | d' b |
  cis2. cis | fis, fis | b r | d,2 4 e2 fis4 | % 41a
  fis2 e4 d2 cis4 | cis2 4 dis2 e4 | fis2 dis4 cis2(b4) |
  fis'2 4 gis2 a4 | 2 gis4 fis2 e4 | b'2 4 e2 4 | % 42a
  d2(cis4 b2) cis4 | b2(a4) r2. | R1. | r2. d~ | d d |
  cis2. a | b b | a fis | g g | % 43a
  fis2. d' | e e | e1.~ | 2. e |
  d1. | fis,2 r4 r r fis | c2 r4 r r c | a'2 r4 r r a | bes2 r4 r r bes | % 44a
  R1.*5 |
  R1.*3 | bes,2 r4 r r bes | g'2 r4 r r g | % 45a
  gis2 r4 r r gis | a2. a~ | a a | R1. | a2. a | r a~ | a a |
  a1.~ | 2. a | a a~ | a a | a a | a a | % 46a
  a2. a | a(d,) | g g | g g | g1.~ | 2. g\fermata \section \time 2/2 |
  R1*19 | % 47
  R1*13 |
  e4 e d d | g g fis fis | fis(e) d(a') | a(g) g(fis) | fis(e) d(b') a(g) g(fis) | a4 a, b a | % 49
  d4(cis fis e | a) g g r | R1 | R | % 50a
  r4 d'~4. 8 | 4 b b4. 8 | 4 g4 4. 8 | 4 e e'4. 8 \section |
  a,4-> 4 4 4 | b-> b b b | g2. 4 | a a a2~ | % 51a
  a2 r | R1*3 | a4 4 4 4 | 4 4 4 4 |
  a2 a | a a | 4 a, b a | d(cis fis e | a) g g r | % 52a
  R1 | R | r4 d'~4. 8 | 4 b b4. 8 |
  b4 g g4. 8 | 4 e r2 | r e'4. 8 \section | 4 e, r2 | % 53
  R1*3 \section \key b \major | R1*3 |
  R1*3 \section \key d \major \time 2/2 | R1*8 | % 55ab
  R1*4 | d'4 d cis a | e' e dis b |
  e,4 fis g gis | a gis a r | r2 r4 gis | a gis a2~ | a1~ | a~ | % 56a
  a1 | 4 4 r2 | g4(a) g(fis) | g(a) g(fis) | g(a) g fis | g(a) g(fis) |
  e2 d4 d | g2 g | a g | fis1( | e2) d4 d | g2 g | % 57a
  a2 a | d,4 4 r2 | d'4 d cis a | R1 | e'4 e dis b |
  b2 b | b b | b b | c c | c c | f d | % 58a
  a2 a | b b~ | b b | b b | b b |
  c2 c | c c | f d | a a4(c) | c2(b4 g | % 59a
  e'4 cis a g | e cis a a' | a2) 4(c) | c c b(g | e' cis a g |
  e4 cis a a' | a2) a | d, r | b'4 b r2 | g4 g e e | % 60a
  a2. 4 | a d, r2 | R1 | r2 a'4 a | 1~ |
  a2. 4 | a d, r2 | R1 | R | r2 a'~ \section \time 3/4 | % 61a
  a4. 8 8. 16 | 8. 16 4 r | d8. 16 g,4. a8 |
  a8. 16 8 d, a'8. 16 \section \time 2/2 | a2 d4 r | R1*20 |
  \bar "|."
}

% footnote: The double system immediately below the choir contains the four choir voices compressed into two systems; this arrangement may be welcome under certain circumstances.

wordsBass = \lyricmode {
  Freu -- de, Freu -- de,
  Dei -- ne Zau -- ber bin -- den wie -- der, was die Mo -- de streng ge -- theilt,
  al --  le Men -- schen wer -- den Brü -- der,
  wo dein sanf -- ter Flü -- gel weilt.

  Ja __ wer auch nur ei -- ne See -- le
  sein nennt auf dem Er -- den rund!
  Und -- wer’s nie ge -- konnt, der steh -- le -- wei -- nend
  sich aus die -- sem Bund.

  Küs -- se gab sie uns und Re -- ben,
  ei -- nen Freund, ge -- prüft im Tod;
  Wol -- lust ward dem Wurm ge -- ge -- ben,
  und der Che -- rub steht vor Gott,
  und der Che -- rub steht vor Gott,
  steht vor Gott, vor Gott, vor Gott.

  Lau -- fet, Brü -- der, eu -- re Bahn, __
  freu -- dig, wie ein Held zum Sie -- gen,
  wie ein Held __ zum Sie -- gen,
  freu -- dig, freu -- dig, wie ein Held __ zum Sie -- gen!

                                % 25a
  Freu -- de, schö -- ner Göt -- ter -- fun -- ken, __
  Toch -- ter aus E -- li -- si -- um,
  wir be -- tre -- ten, feu -- er -- trun -- ken,
  Himm -- li -- sche, dein Hei -- lig -- thum!
  Dei -- ne Zau -- ber bin -- den wie -- der,
  was die Mo -- de streng -- ge -- theilt,
  Al -- le Men -- schen we -- den Brü -- der,
  wo dein sanf -- ter Flü -- gel weilt,
  dei -- ne Zau -- ber bin -- den wie -- der,
  was die Mo -- de streng -- ge -- theilt,
  al -- le Men -- schen wer -- den Brü -- der,
  wo dein sanf -- ter Flü -- gel weilt.
                                % 29a
  Seid um -- schlun -- gen, Mil -- li -- o -- nen!
  Diw -- sen Kuss der gan -- zen Welt!
  Seid um -- schlun -- gen, Mil -- li -- o -- nen!
  Die -- sen Kuss der gan -- zen Welt!
  Brü -- der! ü -- berm Ster -- nen -- zelt
  muss -- ein lie -- ber Va -- ter woh -- nen.
  Brü -- der! ü -- berm Ster -- nen -- zelt
  muss -- ein __ lie -- ber Va -- ter __ woh -- nen.
                                % 32a
  Ihr stürzt nie -- der, Mil -- li -- o -- nen?
  Ah -- nest du den Schö -- pfer,
  Welt? Such’ ihn ü -- berm Ster -- nen -- zelt!
  Ue -- ber Ster -- nen muss er woh -- nen,
                                % 33b
  ü -- ber Ster -- nen muss er woh -- nen.
                                % 35b
  Freu -- de, schö -- ner Göt -- ter -- fun -- ken,
  Toch -- ter aus E -- li -- si -- sum __
  wir be -- tre -- ten feu -- er -- trun -- ken,
  Himm -- li -- sche, dein Hei -- lig thum!
  Seid __ um -- schlun -- gen, Mil -- li -- o -- nen!
  Die -- sen Kuss der gan -- zen Welt, __
  die -- sen Kuss der gan -- zen Welt,
  die -- sen Kuss der gan -- zen Welt!
                                % 39b
  Freu -- de! Freu -- de! wir be -- tre -- ten
  dein __ Hei -- lig -- thum! __
                                % 40b
  Seid __ um -- schlun -- gen, die -- sen  Kuss der gan -- zen Welt!
  Freu -- de, schö -- ner Göt -- ter -- fun -- ken,
  Toch -- ter aus E -- li -- si -- um, __
  wir  be -- tre -- ten feu -- er -- trun -- ken,
  Himm -- li -- sche, dein Hei -- lig -- thum! __
                                % 42b
  Seid __ um -- schlun -- gen, Mil -- li -- o -- nen!
  Die -- sen Kuss der gan -- zen, gan -- zen Welt!
  Ihr stürtz nie -- der Mil -- li -- o -- nen?
  Such’ ihn ü -- berm Ster -- nen -- zelt!
  Brü -- der! Brü -- der!
  ü -- berm Ster -- nen -- zelt muss __ ein lie -- ber
  Va -- ter woh -- nen,
  ein __ lie -- ber Va -- ter woh -- nen.
                                % 49
  Dei -- ne Zau -- ber,
  dei -- me Zau -- ber bin -- den wie -- der,
  bin -- den wie -- der, was die Mo -- de streng __ ge -- theilt.
                                % 50b
  Al -- le Men -- schen, al -- le Men -- schen,
  al -- le Men -- schen,
  al -- le Men -- schen wer -- den Brü -- der,
  wo dein sanf -- ter Flü -- gel weilt. __
                                % 51b
  Dei -- ne Zau -- ber, dei -- ne Zau -- ber bin --den wie -- der,
  was die Mo -- de streng __ ge -- theilt,
  Al -- le Men -- schen, al -- le Men -- schen,
  al -- le Men -- schen, al -- le Men -- schen,
                                % 55c
  Seid um --  schlu -- ngen, Mil -- li -- o -- nen,
  Die -- sen Kuss der gan -- zen Welt,
  der gan -- zen Welt! __
  Brü -- der! ü -- berm Ster -- nen -- zelt
  muss ein lie -- ber __Va -- ter,
  ein lie -- ber Va -- ter woh -- nen,
  ein lie -- ber Va -- ter woh -- nen.
  Seid um -- schlu -- ngen,
  seid um -- schlu -- ngen!
                                % 58a
  Die -- sen Kuss der gan -- zen Welt!
  der gan -- zen Welt!
  der gan -- zen Welt!
  Die -- sen Kuss der gan -- zen Welt!
  der gan -- zen Welt!
  der gan -- zen, __ gan -- zen __ Welt,
  der gan -- zen Welt!
  Freu -- de, Freu -- de,
  schö -- ner Göt -- ter -- fun -- ken!
  schö -- ner Göt -- ter -- fun -- ken!
                                % 61a
  Toch -- ter aus E -- li -- si -- um!
  Freu -- de, schö -- ner Göt -- ter -- fun -- ken!
  Göt -- ter -- fun -- ken!
}

pianoRHone = \relative {
  \global
  <cis' e cis'>4 4(<d fis d'> <e g e'>) | % 8d
  <e g e'>4(<d fis d'>) <e cis>(<d b'>) |
  <e cis'>(q <d fis> <e g>) |
  <e g>4(<d fis> <g, e'> <fis d'>) |
  d'4 r8 8 a4 r8 8~ |
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  s1*4 | s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  s1.*15 |
  s1.*11 | % 33
  s1.*2 | s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  s1*4 s1*6 | % 51
  s1*9 |
  s1*3 s1 % 53
  s1*6 |
  s1*3 | % 55a
  s1*8 |
  s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | s2.*3 |
  <e'' g>32 <d fis> <e g> <fis a> <g b> <fis a> <g b> <e cis'> % 62a
  <fis d'> <e cis'> <fis d'> <g e'> <a fis'> <g e'> <a fis'> <fis d'>
  <e cis'> <fis d'> <g e'> <cis, a'> <d b'> <cis a'> <d b'> <e cis'> \section \time 2/2 |
  <fis d'>4 \ottava #1 <fis d' fis> <g e' g> <a fis' a> |
  q4 <g e' g> <fis d' fis> <d' fis>8 <cis e> |
  <d fis>4 <fis, d' fis> <g e' g> <a fis' a> |
  q4 <g e' g> <fis d' fis> <d' fis>8 <cis e> | % 62b
  <d fis>4 \ottava #0 <e,, cis' e>4 <fis d' fis> <cis' e cis'> |
  <d fis d'>4 <cis e cis'> <d fis d'> <e cis' e> |
  \ottava 1 <fis d' fis>4 <e cis' e> <fis d' fis> <g e' g> |
  q4 <fis d' fis> <g e' g> <a fis' a> |
  \repeat unfold 8 { <fis' a>4(a,8) r } |
  \repeat unfold 8 { q8 a <d fis> a } |
  \tuplet 6/4 {<fis' a>4( \ottava #0 b,, cis d e fis) } | % 62d+
  \tuplet 6/4 {g4( fis g a b cis)}
  \tuplet 6/4 {<d, d'>4(<cis cis'> <d d'> <e e'> <fis fis'> <g g'>) }
  <a a'>4 4 4 4 |
  <d, d'>4 r r2\fermata |
  \bar "|."
}

pianoRHtwo = \relative {
  \global
  s1*5 |
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  s1*4 | s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  s1.*15 |
  s1.*11 | % 33
  s1.*2 | s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  s1*4 s1*6 | % 51
  s1*9 |
  s1*3 s1 % 53
  s1*6 |
  s1*3 | % 55a
  s1*8 |
  s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | s2.*3 |
  s2. | s1*21 |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1-\markup\italic dolce. | s1*3 | s1\pp | % 8d
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  s1*4 | s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  s1.*15 |
  s1.*11 | % 33
  s1.*2 | s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  s1*4 s1*6 | % 51
  s1*9 |
  s1*3 s1 % 53
  s1*6 |
  s1*3 | % 55a
  s1*8 |
  s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | s2.*3 |
  s2. | s1*21 |
}

pianoLHone = \relative {
  \global
  \vo e4 e(fis g) | % 8d
  g4(fis) \ov <a,, a'>-. q-. |
  <a' a'>1~ | 2 <a, a'>4-. q-. |
  <fis'' a>4-. q-. <g a>-. a-. |
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  s1*4 | s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  s1.*15 |
  s1.*11 | % 33
  s1.*2 | s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  s1*4 s1*6 | % 51
  s1*9 |
  s1*3 s1 % 53
  s1*6 |
  s1*3 | % 55a
  s1*8 |
  s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | s2.*3 |
  a,,32 a' a, a' a, a' a, a' a, a' a, a' d, d' d, d' a, a' a, a' a, a' a, a' \section \time 2/2 | % 62a
  \repeat unfold 5 {d,8 d' d, d' d, d' a, a' | }
  d,8 d' a, a' d, d' a a' | % 62b++
%  d,8 d' a, a' d, d' a, d' |
  d,8 d' a, a' d, d' a, a' |
  d,8 d' d, d' d, d' d, d' |
  \repeat unfold 8 {<d, fis d'>4(<d, d'>8) r} |
  \repeat unfold 4 { d'8 d, d' d, d' d, d' d, | }
  \tuplet 6/4 {d'4(b cis d e fis)} | % 62d+
  \tuplet 6/4 {g4(fis g a b cis)} |
  d4 r r2 |
  <d, d'>4 r r2 | <d, d'>4 r r2\fermata |
  \bar "|."
}

pianoLHtwo = \relative {
  \global
  a,1~ | 2 s
  s1*3 |
  s1*19 | % 9
  s1*13 |
  s1*11 | % 11
  s1*9 |
  s1*12 | % 13
  s1*7 |
  s1*6 | % 15
  s1*8 |
  s1*4 | s2.*20 | % 17
  s2.*36 |
  s2.*24 | % 19
  s2.*12 |
  s2.*11 | % 21
  s2.*36 |
  s2.*32 | % 23
  s2.*41 |
  s2.*12 | % 25
  s2.*12 |
  s2.*12 | % 27
  s2.*16 |
  s2 s1.*11 | % 29
  s1.*12 |
  s1.*9 | % 31
  s1.*15 |
  s1.*11 | % 33
  s1.*2 | s2. s1.*3 |
  s1.*8 | % 35
  s1.*8 |
  s1.*8 | % 37
  s1.*8 |
  s1.*8 | % 39
  s1.*8 |
  s1.*7 | % 41
  s1.*8 |
  s1.*8 | % 43
  s1.*10 |
  s1.*12 | % 45
  s1.*12 |
  s1*19 | % 47
  s1*13 |
  s1*7 | % 49
  s1*8 |
  s1*4 s1*6 | % 51
  s1*9 |
  s1*3 s1 % 53
  s1*6 |
  s1*3 | % 55a
  s1*8 |
  s1*6 |
  s1*12 | % 56
  s1*11 |
  s1*11 | % 58
  s1*10 |
  s1*10 | % 60
  s1*5 | s2.*3 |
  s2. | s1*21 |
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
                                % Single soprano solo staff
          \new Staff = sopranosolo \with {
            instrumentName = "Solo Soprano"
            shortInstrumentName = SS
            midiInstrument = "choir aahs"
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = sopranosolo} \teeny \dynamicsSopSolo
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \sopranosolo
            \addlyrics {\tiny \wordsSopSolo}
          >>
                                % Single alto solostaff
          \new Staff = altosolo \with {
            instrumentName = "Solo Alto"
            shortInstrumentName = AS
            midiInstrument = "choir aahs"
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = altosolo} \teeny \dynamicsAltoSolo
            \new Voice \altosolo
            \addlyrics {\tiny \wordsAltoSolo}
          >>
                                % Single tenor solo staff
          \new Staff = tenorsolo \with {
            instrumentName = "Tenor"
            shortInstrumentName = "TS"
            midiInstrument = "choir aahs"
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenorsolo} \teeny \dynamicsTenorSolo
            \new Voice \tenorsolo
            \addlyrics {\tiny \wordsTenorSolo}
          >>
                                % Single bass solo staff
          \new Staff = basssolo \with {
            instrumentName = "Solo Bass"
            shortInstrumentName = "BS"
            midiInstrument = "choir aahs"
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = basssolo} \teeny \dynamicsBassSolo
            \new Voice \basssolo
            \addlyrics {\tiny \wordsBassSolo}
          >>
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            midiInstrument = "choir aahs"
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \soprano
            \addlyrics {\tiny \wordsSop}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsAlto}
          >>
                                % Single tenor I staff
          \new Staff = tenori \with {
            shortInstrumentName = "T1"
            midiInstrument = "choir aahs"
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenori} \dynamicsTenorI
            \new Voice \tenori
            \addlyrics \wordsTenorI
          >>
                                % Single tenor II staff
          \new Staff = tenorii \with {
            shortInstrumentName = "T2"
            midiInstrument = "choir aahs"
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenorii} \dynamicsTenorII
            \new Voice \tenorii
            \addlyrics \wordsTenorII
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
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
            midiInstrument = "choir aahs"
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
            midiInstrument = "acoustic grand piano"
          }
          <<
            \magnifyStaff #4/7
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
            midiInstrument = "acoustic grand piano"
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
      \context { \Score
        \accidentalStyle Score.modern
        \remove Metronome_mark_engraver
%        \remove Staff_collecting_engraver
      }
      \context { \Staff
        \RemoveAllEmptyStaves
        barNumberVisibility = #first-bar-number-invisible-save-broken-bars
        \override BarNumber.break-visibility = ##(#f #t #t)
        \consists Merge_rests_engraver
      }
      \context { \ChoirStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context { \PianoStaff
        \consists Metronome_mark_engraver
        \consists Staff_collecting_engraver
      }
      \context { \Voice
%        \consists Ambitus_engraver
      }
    }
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
