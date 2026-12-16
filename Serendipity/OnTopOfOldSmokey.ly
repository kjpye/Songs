 \version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "On Top of Old Smokey"
%  subtitle    = \markup { from \italic "Breakfast at Tiffany’s" }
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Traditional"
  arranger    = "Arr. Dan Fox"
%  opus        = "opus"

%  poet        = "Johnny Mercer"
%  meter       = "meter"
%  piece       = "piece"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

% #(set-global-staff-size 16)

global = {
  \key c \major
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
  \mark \markup { \box "1a" } s2.*5
}

ChordTrack = \chordmode {
  \repeat volta 4 {
    s4 s2. f s2.*3 | c2. s2.*3 g2.:7
    s2.*3 c2. f c2
  }
}

melody = \relative {
  \global \vo
  \repeat volta 4 {
    c'4 | c e g | c2. | a2.~ | 4 r f | f g a |
    g2.~ | g~ | 4 r \slurDashed c,8.(16) \slurSolid | c4 e g | 2. |
    d2.~ | 2 \slurDashed e8.(16) | f8.(16) \slurSolid e4 d | c2.~ | c~ | 4 r
  }
  \bar "|."
}

nom  = {   \set ignoreMelismata = ##t }
yesm = { \unset ignoreMelismata       }

wordsOne = \lyricmode {
  \stanza "1,5."
  On top of Old Smo -- key __ all cov -- ered with snow, __
  I __ lost my true lov -- er __
  from court -- in’ too slow. __
}

wordsTwo = \lyricmode {
  \stanza "2."
  For court -- in’s a plea -- sure __ but part -- ing is grief, __
  \nom and a \yesm false -- heart -- ed lov -- er __
  is worse __ than a thief. __
}

wordsThree = \lyricmode {
  \stanza "3."
  A thief he will rob you __ and take what you have, __
  \nom but a \yesm false -- heart -- ed lov -- er __
  will \nom send you \yesm to your grave. __
}

wordsFour = \lyricmode {
  \stanza "4."
  "(S)He’ll" hug you and kiss you __ and tell you more lies __
  \nom than the \yesm ties on the rail -- road __
  \nom or the \yesm stars __ in the skies. __
}

wordsMidiOne = \lyricmode {
}

wordsMidiTwo = \lyricmode {
}

wordsMidiThree = \lyricmode {
}

wordsMidiFour = \lyricmode {
}

pianoRHtwo = \relative {
  \global \vt
  s4 | s2. | \repeat unfold 3 {r8. c'16[f8. c16 f8. c16] |} f8.[c16 g'8. c,16 a'8. c,16] |
  \repeat unfold 3 {r8. g16[c8. g16 c8. g16]|} c8.[g16 c8. g16 c8. g16] |
  \repeat unfold 3 {r8. g16 c8. g16 c8. g16]|} a8.[b16 g8. b16 a8. g16] |
  \ss \lh r8. e16[ g8. e16 g8. e16] | r8. f16[a8. f16 a8. f16] | <e g>2
}

pianoLHone = \relative {
  \global \vo
  r4 | r2. f,4(a'-.) a-. | c,4(a'-.) a | f,4(a'-.) a-. | f, e d |
  c 4(e'-.) e-. | g,(e'-.) e-. | c,(e'-.) e-. | c2. | d4(f-.) f-. |
  g,4(f'-.) f-. | d4(f-.) f-. | g,4 a b | c2. | f, | c2 |
}

pianoLHtwo = \relative {
  \global \vt \tiny
  r4 | R2. | f,2 r4 | c'2 r4 | f,2 r4 | f4 e d |
  c2 r4 | g'2 r4 | c,2 r4 | c'2 r4 | d,2 r4 |
  g2 r4 | d2 r4 | g4 a b | c2 r4 | f,2 r4 | c2
}

#(set-global-staff-size 18)

\book {
  \paper {
    output-suffix = single
  }
  \score {
    <<
%      <<
%        \new ChordNames { \ChordTrack }
%        \new FretBoards { \ChordTrack }
%      >>
      <<
        \new PianoStaff <<
          \set PianoStaff.connectArpeggios = ##t
          \new Staff = rh
          <<
            \new Voice \TempoTrack
%            \new Voice \RehearsalTrack
            \new Voice \melody
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
            \addlyrics \wordsThree
            \addlyrics \wordsFour
            \new Voice \pianoRHtwo
          >>
          \new Staff = pianolh
          <<
            \clef bass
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
    output-suffix = singlepage
    top-margin = 0
    left-margin = 7
    right-margin = 1
    paper-width = 190\mm
    page-breaking = #ly:one-page-breaking
    system-system-spacing.basic-distance = #15
    system-separator-markup = \slashSeparator
  }
  \score {
%   \articulate
    <<
%      <<
%        \new ChordNames { \ChordTrack }
%        \new FretBoards { \ChordTrack }
%      >>
      <<
        \new PianoStaff <<
          \set PianoStaff.connectArpeggios = ##t
          \new Staff = rh
          <<
            \new Voice \TempoTrack
                                %            \new Voice \RehearsalTrack
            \new Voice \melody
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
            \addlyrics \wordsThree
            \addlyrics \wordsFour
            \new Voice \pianoRHtwo
          >>
          \new Staff = lh
          <<
            \clef bass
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

\book {
  \paper {
    output-suffix = midi
  }
  \score {
%   \articulate
    <<
%      <<
%        \new ChordNames { \ChordTrack }
%        \new FretBoards { \ChordTrack }
%      >>
      <<
        \new PianoStaff <<
          \set PianoStaff.connectArpeggios = ##t
          \new Staff
          <<
            \new Voice \TempoTrack
                                %            \new Voice \RehearsalTrack
            \new Voice \melody
            \addlyrics \wordsMidiOne
            \addlyrics \wordsMidiTwo
            \addlyrics \wordsMidiThree
            \addlyrics \wordsMidiFour
            \new Voice \pianoRHtwo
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
