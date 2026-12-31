\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "All That I Am"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Sid Tepper & Roy C. Bennett"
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
  \key f \major
  \time 4/4
}

TempoTrack = {
  \global
  \tempo "Moderately Slow, Smoothly, and Tenderley" 4=100
  \set Score.tempoHideNote = ##t
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \textMark \markup\box "66a" s1*3 s2.
  \textMark \markup\box "66b" s4
  \repeat volta 2 {
    s1*3
    \textMark \markup\box "66c" s1*4
    \textMark \markup\box "66d" s1*3
    \textMark \markup\box "67a" s1*3
    \textMark \markup\box "67b" s1*3
    \textMark \markup\box "67c" s1*4
    \textMark \markup\box "67d" s1*4
    \textMark \markup\box "68a" s1*3
    \textMark \markup\box "68b" s1*3
    \alternative {
      { \textMark \markup\box "68c" s1*2 }
      { s1 }
    }
  }
  \textMark \markup\box "68d" s1*4
}

ChordTrack = \chordmode {
  s1*3 s2.
  s4
  \repeat volta 2 {
    bes1:6 c:7^9 f:maj9 | f2:6 d:m bes1:6 c:7^9 f4.:sus4 f8 f2:maj7 | f1:6 a:7 s |
    d1:7 s2 \tuplet 3/2 {s2 d4:7^5} g1:7 | s g2:m7 c:7 s4 r2. | bes1:6 c:7^9 f:maj9 f2:6 d:m | bes1:6 c:7^9 f4.:sus4 f8 f2:maj7 f1:6 |
    a1:7 s d:7 | s2 \tuplet 3/2 {s4 d:9 d:7} g1:9 g:m9 |
    \alternative {
      { f1 s4 r2. | }
      { f1 }
    }
  }
  s2 g:m7 | f1 s2 g:m7 | f1 s |
}

melody = \relative {
  \global
  R1*3 | r2 \section \tuplet 3/2 {f'4 g a} |
  \repeat volta 2 {
    g1~ | 4 r \tuplet 3/2 {e f g} | 4. c,8 2~ |
    c4 r \tuplet 3/2 {f g a} | g1~ | 4 r \tuplet 3/2 {e f g} | bes4. a8 2~ |
    a4 r \tuplet 3/2 {a a a} | 2. 4 | cis2. 4 |
    d4. a8 2~ | 4 r \tuplet 3/2 {a a aes} | g2. 4 | % 67a
    b2. g4 | d'4. c8 2~ | 4 r \tuplet 3/2 {f, g a} |
    g1~ | 4 r \tuplet 3/2 {e f g} | 4. c,8 2~ | 4 r \tuplet 3/2 {f g a} |
    g1~ | 4 r \tuplet 3/2 {e f g} | bes4. a8 2~ | 4 r \tuplet 3/2 {a a a} |
    a2. 4 | cis2. 4 | d4. a8 2~ | % 68a
    a4 r \tuplet 3/2 {d e d} | 4. a8 2~ | 4 4 f4. d8 |
    \alternative {
      { f1~ | 4 r \tuplet 3/2 {f g a} | }
      { f1~ | }
    }
  }
  f4 a f4. d8 |
  f1~ | 4 a f4. d8 | f1~ | 4 r r2 |
  \bar "|."
}

dynamicsMelody = {
  \override DynamicTextSpanner.style = #'none
}

words = \lyricmode {
  All that I
  \repeat volta 2 {
    am __ or ev -- er hope to be __ lies in your hands. __
    You are my des -- ti -- ny. __
    When you are in my arms, I rule the world; __
    And when we’re far a -- part how cruel the world. __
    All that I want __ is to be near to you, __
    To spend my life __ mak -- ing it clear to you; __
    You are my heart, my soul, my dream come true. __
    All that I am I am __ be -- cause of
    \alternative {
      { you. __ All that I }
      { you, __ }
    }
  }
  be -- cause of you, __ be -- cause of you. __
}

midiWords = \lyricmode {
}

pianoRHone = \relative {
  \global
  <d' g c>1\arpeggio | q\arpeggio | q\arpeggio | q4-.\arpeggio r \section
  \tuplet 3/2 {f4 g a}
  \repeat volta 2 {
    \alternative {
      {}
      {}
    }
  }
}

pianoRHtwo = \relative {
  \global
  s1*3 s2 \section
  s2
  \repeat volta 2 {
    \alternative {
      {}
      {}
    }
  }
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1\mp
}

pianoLHone = \relative {
  \global
  f,4 g'8 f bes a4-. c,8-. | f,4 g'8 f bes a4-. c,8-. | f,4 g'8 f bes a4-. c,8-. | f,4-. f-. \section
  r2 |
  \repeat volta 2 {
    \alternative {
      {}
      {}
    }
  }
}

pianoLHtwo = \relative {
  \global
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = repeat
  }
  \score {
    <<
      <<
        \new ChordNames { \ChordTrack }
        \new FretBoards { \ChordTrack }
      >>
      <<
        \new ChoirStaff
        <<
          \new Staff = melody \with {
          }
          <<
            \new Voice \RehearsalTrack
            \new Dynamics \TempoTrack
            \new Dynamics \with {alignAboveContext = melody} \dynamicsMelody
            \new Voice \melody
            \addlyrics \words
          >>
        >>
        \new PianoStaff
        <<
          \new Staff = pianorh \with {
          }
          <<
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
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
  }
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
    \unfoldRepeats
    <<
      <<
        \new ChordNames \ChordTrack
        \new FretBoards \ChordTrack
      >>
      <<
        \new ChoirStaff
        <<
          \new Staff = melody \with {
          }
          <<
            \new Dynamics \TempoTrack
            \new Dynamics \with {alignAboveContext = melody} \dynamicsMelody
            \new Voice \RehearsalTrack
            \new Voice \melody
            \addlyrics \words
          >>
        >>
        \new PianoStaff
        <<
          \new Staff = pianorh \with {
          }
          <<
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \dynamicsPiano
          \new Staff = pianolh \with {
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
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = midi
  }
  \score {
    \unfoldRepeats
%   \articulate
    <<
      <<
        \new ChordNames = guitar \with {
          midiInstrument = "Acoustic Guitar (Nylon)"
        }
        \ChordTrack
      >>
      <<
        \new ChoirStaff
        <<
          \new Staff = melody \with {
            midiInstrument = "choir aahs"
          }
          <<
            \new Dynamics \TempoTrack
            \new Dynamics \dynamicsMelody
            \new Voice \melody
            \addlyrics \midiWords
          >>
        >>
        \new PianoStaff
        <<
          \new Staff = piano \with {
            midiInstrument = "acoustic grand piano"
          }
          <<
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
