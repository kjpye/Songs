\version "2.27.6"

\include "../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Prayer"
  subtitle    = "from “Hansel and Gretel”"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

%  composer    = "composer"
%  arranger    = "arranger"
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
  \tempo Moderately 4=76
  s1
  \set Score.tempoHideNote = ##t
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "2a" } s1*3
  \textMark \markup { \box "2b" } s1*3
  \textMark \markup { \box "3a" } s1*3
  \textMark \markup { \box "3b" } s1*3
  \textMark \markup { \box "3c" } s1*3
  \textMark \markup { \box "4a" } s1*3
  \textMark \markup { \box "4b" } s1*3
  \textMark \markup { \box "4c" } s1*3
  \textMark \markup { \box "5a" } s1*3
  \textMark \markup { \box "5b" } s1*3
  \textMark \markup { \box "5c" } s1*3
  \textMark \markup { \box "6a" } s1*3
  \textMark \markup { \box "6b" } s1*3
  \textMark \markup { \box "6c" } s1*3
  \textMark \markup { \box "7a" } s1*3
  \textMark \markup { \box "7b" } s1*3
  \textMark \markup { \box "7c" } s1*3
}

dynamicsVocal = {
  \override DynamicTextSpanner.style = #'none
  s1*2 | s1\mp | s1*3 |
  s1\omit\cresc-\markup\italic "poco a poco cresc." | s1*3 | s1\mf | s1*4 | % 3
  s1*7 | s2 s\> | s1 |
  s1\! | s1*4 | s1\mp | s1*3 | % 5
  s1\omit\cresc-\markup\italic "poco a poco cresc." | s1*3 | s1\mf | s1*4 |
  s1*6 | s2 s\> | s1 | s1\! | % 7
}

soprano = \relative {
  \global
  R1*2 | c'4 e e g |
  a4 g4 2 | c4 g g e | e d8(c) d4 r |
  f4 f e e | d2 c4 r | g' g g f | % 3a
  f4.(e8) d4 r | aes'4 4 g4. aes8 | bes2 a4 r |
  c4 c b4. c8 | d2 c4 r | f, a a c |
  c2 g4 r | g bes bes d | 2 a4 r | % 4a
  a4 c c e | e d c fis, | g a b c |
  f2(e4) d | c1~ | c |
  R1*3 | % 5a
  R1*2 | c,4 e e g |
  a4 g4 2 | c4 g g e | e d8(c) d4 r |
  f4 f e e | d2 c4 r | g' g g f | % 6a
  f4.(e8) d4 r | aes'4 4 g4. aes8 | bes2 a4 r |
  c4 c b4. c8 | d2 c4 r | f, a a c |
  c2 g4 r | g bes bes d | 2 a4 r | % 7a
  a4 c c e | e d c fis, | g a b c |
  f2(e4) d | c1~ | 1 |
}

words = \lyricmode {
  When at night I go to sleep,
  Four -- teen an -- gels watch do __ keep.
  Two my head are guard -- ing,
  Two my feet are guid -- ing,
  Two are on my right hand,
  Two are on my left hand,
  Two who warm -- ly cov -- er,
  Two who o’er me hov -- er,
  Two to point when I a -- rise
  the way to heav -- en’s par -- a -- dise. __

  God sends an -- gels down to me
  while I sleep so si -- lent -- ly.
  Two put faith with -- in me,
  Two grant peace a -- round __ me,
  Two with faith up -- hold me,
  Two with truth en -- fold me,
  Two bring hope and good -- ness,
  Two bring joy and glad -- ness,
  Two grant bless -- ings from a -- bove
  to fill God’s world with heav’n -- ly love.
}

alto = \relative {
  \global
  R1*2 | c'4 c c e |
  f4 d e(f) | e e e c | c c b r |
  d4 d d c | c(b) c r | e cis d d | % 3a
  d4(cis) d r | d bes ees ees | e(c) f r |
  fis4 d g g | f2 e4 r | f f f f |
  e2 4 r | ees d d g | f2 4 r | % 4a
  e4 e e a | fis fis fis d | e e e e |
  a2(g4) f | e1~ | e |
  R1*3 | % 5a
  R1*2 | c4 c c e |
  f4 d e(f) | e e e c | c c b r |
  d4 d d c | c(b) c r | e cis d d | % 6a
  d4(cis) d r | d bes ees ees | e(c) f r |
  fis4 d g g | f2 e4 r | f f f f |
  e2 4 r | ees d d g | f2 4 r | % 7a
  e4 e e a | fis fis fis d | e e e e |
  a2(g4) f | e1~ | e |
}

pianoRHone = \relative {
  \global
  r2 <e' g>2^"L.H." | r2 q^"L.H." | r q^"L.H." |
  <c f>8 f, <b d> g <c e> g <d' g> g, | % 2b
  <c e>8 e, a c~<c g'> g c e~ |
  <fis, e'>8 a c d~<b d> g b <g a cis e> |
  <a d f>8 f a d~<d e> g, c e | % 3a
  \vo d2 \ov <e, a c>8 d' <g, c e> f' |
  \vo g2 \ov <f, d'>8 a d f |
  <bes, d>8 g <a cis> g <f d'> a d f | % 3b
  r8 f, aes bes r g b ees |
  r8 g, bes c r a c f |
  r8 a, c d r b d g | % 3c
  r8 d <b f'> <d aes'> <c a'> c' <f, bes d>-- <e bes' e>-- |
  \vo <f a c f>1 |
  \ov <g c g'>2 g8 e c' g | % 4a
  <ees g>8 c <d g bes> bes r d g bes |
  <d, f a d>2 <d f a>8 a d f |
  <c e g>2 e8 a c e~ | % 4b
  <fis, a c e>2 c8 d f a |
  <c, g'>8 g c e g c, e g |
  <a, c f>8 g' a c <d, f b> c' d g, | % 4c
  <e c'>4 <g e'> q <c g'> |
  \vo a'4 g4 2 |
  c4 g <c, g'> e | % 5a
  e4 d8 c d4 c8 d |
  e4 d8 c <f, d'>2 |
  \ov \repeat unfold 3 {r2 <e g>^"L.H."} | % 5b
  <c f>8 f, <b d> g <c e> g <d' g> g, | % 5c
  <c e>8 e, a c~<c g'> g c e~ |
  <fis, e'>8 a c d~<b d> g b <g a cis e> |
  <a d f>8 f a d~<d e> g, c e | % 6a
  \vo d2 \ov <e, a c>8 d' <g, c e> f' |
  \vo g2 \ov <f, d'>8 a d f |
  <bes, d>8 g <a cis> g <f d'> a d f | % 6b
  r8 f, aes bes r g b ees |
  r8 g, bes c r a c f |
  r8 a, c d r b d g | % 6c
  r8 d <b f'> <d aes'> <c a'> c' <f, bes d>-- <e bes' e>-- |
  \vo <f a c f>1 |
  \ov <g c g'>2 g8 e c' g | % 7a
  <ees g>8 c <d g bes> bes r d g bes |
  <d, f a d>2 <d f a>8 a d f |
  <c e a>2 e8 a c e~ | % 7b
  <fis, a c e>2 c8 d f a |
  <c, g'>8 g c e g c, e g |
  <a, c e>8 g' a c <d, f b> c' d g, | % 7c
  <e c'>4 <g e'> q <c g'> |
  \vo a'4 g4 2 |
}

pianoRHtwo = \relative {
  \global \vt
  s1*6 |
  s1 | <a c>8 f <g b> a s2 | c8 g cis e s2 | % 3a
  s1*3 |
  s1*2 | r8 f, a c f a c f |
  s1*8 | <c e>1 | % 4
  <c e>2 s | <fis, a c>1 | <f a c>2 a4 g | s1*6 |
  s1 | <a, c>8 f <g b> f s2 | c'8 g cis e s2 | s1*5 | r8 f, a c f a c f | % 6
  s1*8 | <c e>1 |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1\mp | s1*5 |
  s1\omit\cresc-\markup\italic "poco a poco cresc." | s1*3 | s1\mf | s1*4 | % 3
  s1*6 | s4. s8\> s2 | s1\mp | s1 |
  s1*9 | % 5
  s1\omit\cresc-\markup\italic "poco a poco cresc." | s1*3 | s1\mf | s1*4 |
  s1*6 | s4. s8\> s2 | s1\mp | s1 |
}

pianoLHone = \relative {
  \global \vo
  r8 e^".R.H." <g c> e \repeat unfold 5 { r e q e} |
  a,4 b c \ov <b, b'> | <a a'>2 <e e'> | <d' a'> <g d'>4. e8 |
  <d a'>2 <e c'> | <f c'>4 g a <g, g'>8 <f f'> | <e e'>4 <a a'> <d a'>2 | % 3a
  <g, g'>4 <a a'>~<d a'>2 | d8 bes' d4 ees,8 bes' ees g | e, c' e4 f,8 c' f a |
  fis,8 d' fis4 fis,8 d' g b | <gis, f'>2 <a e'>4 <g g'>8-- <c, c'>-- | \vo r8 a' c f a2 |
  \ov e,8 c' g' c~2 | <c,, c'>4 <g g'> g''2 | <d, a'>8 d' f a~2 | % 4a
  a,8 e' a c~2 | d,,8 a' fis' a~2 | <g, e'>1 |
  <g f'>2 g' | c,,8 g' e' g c e~4 | bes,8 c e g \rh c e g4 \lh \ov |
  a,,8 e' a c \rh e g~4 \lh \ov | d,,8 a' fis' a c d~4 | g,,8 d' f a c4 b | % 5a
  \vo r8 e,^"L.H." <g c> e \repeat unfold 5 {r8 e <g c> e} |
  a,4 b d \ov <b, b'> | <a a'>2 <e e'> | <d' a'> <g d'>4. e8 |
  <d a'>2 <e c'> | <f c'>4 g a <g, g'>8 <f f'> | <e e'>4 <a a'> <d a'>2 | % 6a
  <g, g'>4 <a a'>~<d a'>2 | d8 bes' d4 ees,8 bes' ees g | e, c' e4 f,8 c' f a |
  fis,8 d' fis4 g,8 d' g b | <gis, f'>2 <a e'>4 <g g'>8-- <c, c'>-- | \vo r8 a' c f a2 |
  a,8 e' a c~2 | <c,, c'>4 <g g'> g''2 | <d, a'>8 d' f a~2 | % 7a
  a,8 e' a c~2 | d,,8 a' fis' a~2 | <g, e'>1 |
  <g f'>2 g' | c,,8 g' e' g c e~4 | bes,8 c e g \rh c e g4 \lh |
}

pianoLHtwo = \relative {
  \global \vt
  <c, g'>1 | q | q |
  c2. s4 | s1*2 |
  s1*8 | <f, f'>1 | % 3
  s1*9 |
  s1*3 | <c' g'>1 | q | q | c2. s4 | s1*2 | % 5
  s1*8 | <f, f'>1 |
  s1*9 | % 7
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
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsVocal
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics \words
          >>
                                % Single alto staff
          \new Staff = alto \with {
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsVocal
            \new Voice \alto
            \addlyrics \words
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
            midiInstrument = "acoustic grand piano"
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
%      indent = 1.5\cm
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
