\version "2.27.6"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "A Carol of Adoration"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Edgar Pettman, 1867-1943"
  arranger    = "adap. W.A. Pickard-Cambridge"
%  opus        = "opus"

%  poet        = "poet"
%  meter       = "meter"
%  piece       = "piece"

% centered at bottom
%  tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

% #(set-global-staff-size 16)

% \paper {
%   #(set-paper-size "a4")
%   line-width = 180\mm
%   left-margin = 20\mm
%   bottom-margin = 10\mm
%   top-margin = 10\mm
% }

global = {
  \key f \major
  \time 6/8
  \tempo "Slowly and Softly" 4.=40
  \partial 8
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box 5 }
  \mark \markup { \circle "1a" } s8 s2.*3
  \mark \markup { \circle "1b" } s2.*2
  \mark \markup { \circle "1c" } s2. s2. s2 s8
}

soprano = \relative c'' {
  a8
  d4 c8 a4 a16(bes)
  c8(a) g f4 g8
  a8(f) g a4 f16(g)
  a8(c) a g4 c8
  d4 e16(d) c4 f,8
  bes4 c16(bes) a4 a8
  g8.(f16) g8 a4 f8
  f4 d8 f4
}

dynamicsSop = {
}

alto = \relative c' {
  f8
  a8(g16 f) e8 e(d) d
  c8.(d16) e8 e(d) d16(e)
  f4 e8 f4 f8
  f4 f8 f(e) f
  f16(a g f) e8 e16(g f e) d8
  d16(f e d) c8 c8(d16 e) f(e)
  d4 d16(e) f4 c8
  c8(bes) bes c4
}

dynamicsAlto = {
}

dynamicsWomen = {
}

dynamicsMen = {
}

tenor = \relative c' {
  \voiceOne
  \clef "treble_8"
  d16(c)
  bes8.(a16) g8 g(f) f
  f8(c') bes a4 bes8
  c4 c8 c4 d8
  c8~(c16 a) a(c) c4 c8
  bes4 bes8 c4 d16(c)
  bes4 g8 bes4 c8
  bes8(a) bes8 c4 a8
  f4 f16(g) a4
}

dynamicsTenor = {
}

bass= \relative c {
  \voiceTwo
  \clef bass
  d8
  d4 d8 d4 bes8
  a8.(bes16) c8 d4 bes8
  f8(a) c f(a) bes
  a8~(a16 f) f(a) c4 a8
  bes4 g8 a4 d,8
  g4 e8 f4 a,8
  bes8(d) g f4 a,8
  a8(d) bes f'4
}

dynamicsBass = {
}

dynamicsPiano = {
}

pianoRH = \relative c' {
  c4
}

pianoRHone = \relative c' {
  \clef bass
  \voiceOne
  c4
}

pianoRHtwo = \relative c' {
  \voiceTwo
  c4
}

pianoLH = \relative c' {
  \oneVoice
  c4
}

pianoLHone = \relative c' {
  \clef bass
  \voiceOne
  c4
}

pianoLHtwo = \relative c' {
  \clef bass
  \voiceTwo
  c4
}

wordsOne = \lyricmode {
  \stanza "1."
  O Babe Di- vine, now will I sing
  To Thee a song of love- long- ing:
  Make in my heart a quick well- spring,
  Thy- self to love a- bove all things.
}

wordsOneMidi = \lyricmode {
  "O " "Babe " "Di" "vine, " "now " "will " "I " "sing "
  "/To " "Thee " "a " "song " "of " "love-" "long" "ing: "
  "/Make " "in " "my " "heart " "a " "quick " "well" "spring, "
  "/Thy" "self " "to " "love " "a" "bove " "all " "things. "
}

wordsTwo = \lyricmode {
  \stanza "2."
  O Hol- y Child, my dim heart's gleam,
  O bright- er than the sun- ny beam!
  As Thou wast born in Beth- le- hem,
  Be born in me and be my dream.
}

wordsTwoMidi = \lyricmode {
  "/O " "Hol" "y " "Child, " "my " "dim " "heart's " "gleam, "
  "/O " "bright" "er " "than " "the " "sun" "ny " "beam! "
  "/As " "Thou " "wast " "born " "in " "Beth" "le" "hem, "
  "/Be " "born " "in " "me " "and " "be " "my " "dream. "
}

wordsThree = \lyricmode {
  \stanza "3."
  O Prince of Peace, my dark soul's light!
  _ Thou art day with- out a night:
  O give me strength and give me might
  E- ver to love Thy- self a- right.
}

wordsThreeMidi = \lyricmode {
  "/O " "Prince " "of " "Peace, " "my " "dark " "soul's " "light! "
  _ "/Thou " "art " "day " "with" "out " "a " "night: "
  "/O " "give " "me " "strength " "and " "give " "me " "might "
  "/E" "ver " "to " "love " "Thy" "self " "a" "right. "
}

wordsFour = \lyricmode {
  \stanza "4."
  O Son of God, Thou war- rior best!
  Thy love, Thou in mine heart make fast;
  When I go North, South, East or West
  In Thee a- lone may I find rest.
}

wordsFourMidi = \lyricmode {
  "/O " "Son " "of " "God, " "Thou " "war" "rior " "best! "
  "/Thy " "love, " "Thou " "in " "mine " "heart " "make " "fast; "
  "/When " "I " "go " "North, " "South, " "East " "or " "West "
  "/In " "Thee " "a" "lone " "may " "I " "find " "rest. "
}

wordsFive = \lyricmode {
  \stanza "5."
  Je- su, it well for him shall be
  That in Thy bliss Thy- self shall see:
  O then with love- chords draw Thou me,
  That I may come and dwell with Thee.
}

wordsFiveMidi = \lyricmode {
  "/Je" "su, " "it " "well " "for " "him " "shall " "be "
  "/That " "in " "Thy " "bliss " "Thy" "self " "shall " "see: "
  "/O " "then " "with " "love" "chords " "draw " "Thou " "me, "
  "/That " "I " "may " "come " "and " "dwell " "with " "Thee. "
}

\book {
  \paper {
    output-suffix = repeat
  }
  \score {
    <<
      \new ChoirStaff <<
                                % Joint soprano/alto staff
        \new Dynamics \dynamicsWomen
        \new Staff \with { instrumentName = #"Soprano/Alto" shortInstrumentName = #"SA" } <<
          \new Voice \RehearsalTrack
          \new Voice = "soprano" { \voiceOne \global \soprano \bar "|." }
          \new Voice = "alto"    { \voiceTwo \global \alto    }
          \new Lyrics \lyricsto "soprano" \wordsOne
          \new Lyrics \lyricsto "soprano" \wordsTwo
          \new Lyrics \lyricsto "soprano" \wordsThree
%          \new Lyrics \lyricsto "soprano" \wordsFour
%          \new Lyrics \lyricsto "soprano" \wordsFive
        >>
                                % Joint tenor/bass staff
        \new Dynamics \dynamicsMen
        \new Staff \with { instrumentName = #"Tenor/Bass" shortInstrumentName = #"TB" } <<
          \new Voice = "tenor" { \voiceOne \global \tenor }
          \new Voice = "bass"  { \voiceTwo \global \bass  }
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
    output-suffix = single
  }
  \score {
    <<
      \new ChoirStaff <<
                                % Joint soprano/alto staff
        \new Dynamics \dynamicsWomen
        \new Staff \with { instrumentName = #"Soprano/Alto" shortInstrumentName = #"SA" } <<
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \voiceOne \global \soprano \bar "||" \break
                                                     \soprano \bar "||" \break
                                                     \soprano \bar "|." }
          \new Voice = "alto"    { \voiceTwo \global \alto    \alto    \alto    }
          \new Lyrics \lyricsto "soprano" {
            \wordsOne
            \wordsTwo
            \wordsThree
           %\wordsFour
           %\wordsFive
          }
        >>
                                % Joint tenor/bass staff
        \new Dynamics \dynamicsMen
        \new Staff \with { instrumentName = #"Tenor/Bass" shortInstrumentName = #"TB" } <<
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
    <<
      \new ChoirStaff <<
                                % Joint soprano/alto staff
        \new Dynamics \dynamicsWomen
        \new Staff \with { instrumentName = #"Soprano/Alto" shortInstrumentName = #"SA" } <<
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \voiceOne \global \soprano \bar "||" \break
                                                     \soprano \bar "||" \break
                                                     \soprano \bar "|." }
          \new Voice = "alto"    { \voiceTwo \global \alto    \alto    \alto    }
          \new Lyrics \lyricsto "soprano" {
            \wordsOne
            \wordsTwo
            \wordsThree
           %\wordsFour
           %\wordsFive
          }
        >>
                                % Joint tenor/bass staff
        \new Dynamics \dynamicsMen
        \new Staff \with { instrumentName = #"Tenor/Bass" shortInstrumentName = #"TB" } <<
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
    output-suffix = single-sop
  }
  \score {
    <<
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
    output-suffix = single-alto
  }
  \score {
    <<
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
    output-suffix = single-tenor
  }
  \score {
    <<
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
    output-suffix = single-bass
  }
  \score {
    <<
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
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
  \bookOutputSuffix singlepage-sop
  \paper {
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
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
  \bookOutputSuffix singlepage-alto
  \paper {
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
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \new Dynamics \with {alignAboveContext = alto} \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
  \bookOutputSuffix singlepage-tenor
  \paper {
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
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \new Dynamics \with {alignAboveContext = tenor} \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
  \bookOutputSuffix singlepage-bass
  \paper {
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
      \new ChoirStaff <<
                                % Soprano staff
        \new Staff = soprano \with {
          instrumentName = Soprano
          shortInstrumentName = S
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsWomen
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \global \soprano \bar "||" \break
                                           \soprano \bar "||" \break
                                           \soprano \bar "|." }
        >>
                                % Alto staff
        \new Staff = alto \with {
          instrumentName = Alto
          shortInstrumentName = A
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsWomen
          \new Voice = "alto"    { \global \alto \alto \alto }
        >>
                                % Tenor staff
        \new Staff = tenor \with {
          instrumentName = Tenor
          shortInstrumentName = T
        }
        <<
          \magnifyStaff #4/7
          \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsMen
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
        >>
                                % Bass staff
      \new Staff = bass \with {
        instrumentName = Bass
        shortInstrumentName = B
      }
      <<
          \new Dynamics \with {alignAboveContext = bass} \dynamicsMen
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
          \addlyrics {\wordsOne \wordsTwo \wordsThree}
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
  \bookOutputSuffix "midi"
  \score {
    <<
      \new ChoirStaff <<
                                % Joint soprano/alto staff
        \new Dynamics \dynamicsWomen
        \new Staff \with { instrumentName = #"Soprano/Alto" shortInstrumentName = #"SA" } <<
          \new Voice { \RehearsalTrack \RehearsalTrack \RehearsalTrack }
          \new Voice = "soprano" { \voiceOne \global \soprano \bar "||" \break
                                                     \soprano \bar "||" \break
                                                     \soprano \bar "|." }
          \new Voice = "alto"    { \voiceTwo \global \alto    \alto    \alto    }
          \new Lyrics \lyricsto "soprano" {
            \wordsOneMidi
            \wordsTwoMidi
            \wordsThreeMidi
           %\wordsFourMidi
           %\wordsFiveMidi
          }
        >>
                                % Joint tenor/bass staff
        \new Dynamics \dynamicsMen
        \new Staff \with { instrumentName = #"Tenor/Bass" shortInstrumentName = #"TB" } <<
          \new Voice = "tenor" { \global \tenor \tenor \tenor }
          \new Voice = "bass"  { \global \bass  \bass  \bass  }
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
