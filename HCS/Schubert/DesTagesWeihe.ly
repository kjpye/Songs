\version "2.27.6"

\include "../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Des Tages Weihe"
  subtitle    = "(Schiksalslenker, blicke nieder)"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Franz Schubert (1797–1828)"
  arranger    = "22 Novewmber 1822"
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
  \key aes \major
  \time 3/4
}

TempoTrack = {
  \tempo Larghetto 4=66
  \set Score.tempoHideNote = ##t
  s4
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "1a" } s2.*7
  \textMark \markup { \box "1b" } s2.*5
  \textMark \markup { \box "1c" } s2.*5
  \textMark \markup { \box "1d" } s2.*4
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
}

soprano = \relative {
  \global
  R2.*7 |
  \bar "|."
}

wordsSop = \lyricmode {
}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
}

alto = \relative {
  \global
  R2.*7 |
}

wordsAlto = \lyricmode {
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
}

tenor = \relative {
  \global
  R2.*7 |
}

wordsTenor = \lyricmode {
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
  s2.*6 | s2.\p |
}

bass = \relative {
  \global
  R2.*6 | c'2~8 g |
  g8(bes) aes4 r | bes4(des) c8(aes) | g8.(aes16) bes4 r | c8 des ees2~ | \tuplet 3/2 {8 aes, bes} c4~(16 des) bes(g) |
  f2 aes8. des16 | c4. bes8 aes ges | f8.(aes16) des4 ces8. des16 | bes4. 8 ces16(des) ees(des) | bes2 8. 16 |
  \bar "|."
}

wordsBass = \lyricmode {
  Schick -- sals --
}

pianoRHone = \relative {
  \global
  <ees' c'>2(<ees bes'>4 |
  <des aes' des>2 <ees aes c>4 |
  <f aes f'>2 <ees aes ees'>8.) c'16 |
  <ees, aes>4.-. 8-.(<ees g>-. <ees c'>-.) |
  <ees g bes>2.~^(<ees aes>2) r4 |
  r8 <ees aes c>8-.(r q r <des ees g bes>-.) |
}

pianoRHtwo = \relative {
  \global
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s2.\pp | s2 s4\< | s2.\> | s\! | s4.\< s\> | s2.\! | s\pp |
}

pianoLHone = \relative {
  \global
  <aes c>2(<g bes>4 |
  <f aes>2 <ees aes c>4 |
  <des aes' des>2 <c aes' c>8.) aes16 |
  <ees' c'>4. 8-.(<ees bes'>-. <ees ees'>-.) |
  <ees des'>2.( |
  <aes c>2) r4 |
  aes,8 r c r ees r |
  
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
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics \wordsSop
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
            \addlyrics \wordsAlto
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
            \addlyrics \wordsTenor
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
            \addlyrics \wordsBass
          >>
        >>
        \new PianoStaff = piano <<
          \new Staff = pianorh \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern-cautionary
          }
          <<
            \new Voice \TempoTrack
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
            midiInstrument = "acoustic grand piano"
            \accidentalStyle Score.modern-cautionary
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
        \RemoveEmptyStaves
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
