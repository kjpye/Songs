\version "2.27.6"

\include "../../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Meet Me in St Louis"
%  subtitle    = "subtitle"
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
  \time 3/4
}

TempoTrack = {
  \tempo 4=120
  \set Score.tempoHideNote = ##t
  s4
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "1a" } s2.*7
  \textMark \markup { \box "1b" } s2.*7
  \textMark \markup { \box "2a" } s2.*6
  \textMark \markup { \box "3a" } s2.*6
  \textMark \markup { \box "4a" } s2.*5
  \textMark \markup { \box "5a" } s2.*7
  \textMark \markup { \box "6a" } s1*4
}

solo = \relative {
  R2.*7 |
  R2. | c'2 d4 | e2 f4 | g e' e | c g2 | a2 c4 | b2 a4 |
  g2.~ | 2 r4 | c,2 d4 | e2 f4 | g2 e'4 | c g2 | % 2
  a2 d4 | 2 e4 | d2. | r4 d dis | e2 d4 | c2 b4 |
  e4 a,2~ | 4 gis a | d2 c4 | b2 a4 | d g,2 |
  f4 e d | c2 d4 | e2 f4 | g e' e | c g2 | a c4 | d2 c4 \time 4/4 | % 5
  c1~ | c~ | c | R |
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
}

soprano = \relative {
  \global
  R2.*7 |
  R2. | c'2 d4 | e2 f4 | g c c | g e2 | a c4 | b2 a4 |
  g2.~ | 2 r4 | c,2 d4 | e2 f4 | g4 r c | g e2 | % 2
  a2 d4 | 2 c4 | d2. | r4 d dis | e2 d4 | c2 b4 |
  e4 a,2~ | 4 gis a | d2 c4 | b2 a4 | d g,2 |
  f4 e d | c2 d4 | e2 f4 | g c c | g e2 | a2 c4 | d2 c4 \time 4/4 | % 5
  <e g>1~ | q~ | q~ | 8 r r4 r2 |
}

words = \lyricmode {
  Meet me in St. Lou -- is, St. Lou -- is,
  Meet me at the Fair. __
  You will see the lights are shin -- ing
  ev -- ery -- where in there.
  You can dance the Hoo -- chie Coo -- chie,
  with your lit -- tle toots -- ie woots -- ie.
  Why don’t you meet me in St. Lou -- ie, St. Lou -- ie,
  Meet me at the Fair! __
}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
}

alto = \relative {
  \global
  R2.*7 |
  R2. | c'2 b4 | c2 d4 | e g g | e c2 | f2 a4 | g2 f4 |
  e2.( | d2) r4 | c2 b4 | c2 d4 | e r g | e c2 | % 2
  fis2 4 | 2 4 | f2. | r4 d dis | e2 fis4 | g2 gis4 |
  a4 e2~ | 4 gis a | d,2 e4 | f2 fis4 | g d2 |
  f4 e d | c2 b4 | c2 4 | e g g | e c2 | fis2 4 | f2 a4 \time 4/4 | % 5
  c1~ | c~ | c~ | c8 r r4 r2 |
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
}

tenor = \relative {
  \global
  R2.*7 |
  R2. | c'2 d4 | c2 b4 | c c c | g4 2 | c2 f4 | 2 b,4 |
  c2.( | b2) r4 | c2 d4 | c2 b4 | c r c | g4 2 | % 2
  c2 b4 | a2 c4 | b2. | r4 d dis | e2 d4 | c2 b4 |
  cis4 g'2~ | 4 gis, a | d2 c4 | b2 a4 | b f'2 |
  f4 e d | c2 d4 | c2 4 | c c c | g4 2 | c d4 | b2 f'4 \time 4/4 | % 5
  <e g>1~ | q~ | q~ | q8 r r4 r2 |
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
}

bass = \relative {
  \global
  R2.*7 |
  R2. | c'2 b4 a2 aes4 | g g g | e4 2 | f2 4 | g2 4 |
  g2.~ | 2 r4 | c2 b4 a2 aes4 | g4 r g | e4 2 | % 2
  d2 4 | 2 4 | g2. | r4 d dis | e2 fis4 | g2 gis4 |
  a4 cis2( | c4) gis a | d,2 e4 | f2 fis4 | g b2 |
  f4 e d | c2 b'4 | a2 aes4 | g g g | e4 2 | d2 a'4 | g2 4 \time 4/4 | % 5
  c1~ | c~ | c~ | 8 r r4 r2 |
  \bar "|."
}

pianoRHone = \relative {
  \global
  <c' c'>2(<d d'>4 | <e e'>2) <f f'>4( | <g g'> <e' e'>2 | <c c'>4 <g g'>2) | <a a'>2(<e e'>4 <b b'>2 <a a'>4) | g2. |
}

pianoRHtwo = \relative {
  \global
  s2.*7 |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
}

pianoLHone = \relative {
  \global
  c,4 <e' g> q | g, <e' g c> <aes b d> | <c,, c'> <e' g c> <g c e> | g, <e' g c> <g c e> | g, <f' g d'> q | <c, c'> <e' g c> <g c e> |
}

pianoLHtwo = \relative {
  \global
  s2.*7
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = repeat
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
          instrumentName = Solo
          shortInstrumentName = So
          midiInstrument = "choir aahs"
          \accidentalStyle Score.modern
        }
        <<
          \new Voice \TempoTrack
          \new Voice \RehearsalTrack
          \new Voice \solo
          \addlyrics \words
        >>
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
            \new Voice \soprano
            \addlyrics \words
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \words
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \words
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \words
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            printPartCombineTexts = ##f
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \new Voice \TempoTrack
            \new Voice \partCombine \pianoRHone \pianoRHtwo
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
            printPartCombineTexts = ##f
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \clef "bass"
            \new Voice \partCombine \pianoLHone \pianoLHtwo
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
