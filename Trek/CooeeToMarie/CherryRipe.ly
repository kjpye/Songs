\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Cherry Ripe"
%  subtitle    = "sung by Madame Vestris"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "C. E. Horn."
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
  \key ees \major
  \time 4/4
}

TempoTrack = {
  \set Score.tempoHideNote = ##t
  \tempo Andantino 4=100 s1*50
  \tempo "Relantando." 4=90 s1
  \tempo 4=45 s4 \tempo 4=90 s4 \tempo 4=45 s4 \tempo 4=90 s4 |
  s1*2 |
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \textMark \markup\box "1a" s1*2
  \textMark \markup\box "1b" s1*3
  \textMark \markup\box "1c" s1*3
  \textMark \markup\box "2a" s1*3
  \textMark \markup\box "2b" s1*3
  \textMark \markup\box "2c" s1*3
  \textMark \markup\box "2d" s1*3
  \textMark \markup\box "3a" s1*3
  \textMark \markup\box "3b" s1*3
  \textMark \markup\box "3c" s1*3
  \textMark \markup\box "3d" s1*3
  \textMark \markup\box "4a" s1*2
  \textMark \markup\box "4b" s1*3
  \textMark \markup\box "4c" s1*3
  \textMark \markup\box "4d" s1*2
  \textMark \markup\box "5a" s1*3
  \textMark \markup\box "5b" s1*2
  \textMark \markup\box "5c" s1*3
  \textMark \markup\box "5d" s1*4
}

melody = \relative {
  \global
  R1*8 \section |
  g'8\omit\p bes8 4 c8 bes8 4 | 4 r8 ees16(f) ees4(d) | ees4. d8 c4 bes |
  aes8(bes16 aes) g8(aes16 g) f4(bes8) r | g8 bes8 4 c8 bes8 4 | ees4 g8->(f->) ees4(\grace {f16 ees} d4) |
  ees4. 8 f(ees) c(aes) | g(bes) aes(f) ees4 r | R1 |
  R1 | bes'4. 8 \acciaccatura c8 bes4. 8 | ees4. d8 \grace {d16 ees32 d} c4 r |
  f,4. g16(a) bes4 r8 bes | a8(g) d'(c) \grace bes4 a2 | f'4. d8 ees4. \grace {f16 ees d8} c | % 3a
  bes4. c16(d) f,4 r | f'4. d8 \grace f16 ees4.-> \grace d16 c8-> | bes4. c16(d) f,4 r |
  bes4. a8 g(a) bes(\grace d16 c8) | bes4. a8 bes4 r | g8 bes8 4 c8 bes8 4 |
  bes4. ees16(f) ees4(d8) r | ees4. d8 \appoggiatura d8 c4 bes | aes8(bes16 aes) g8(aes16 g) f4(bes8) r |
  g8 bes8 4 c8 bes8 4 | ees4 g8(f) ees4(d8) r | % 4a
  ees4. 8 f8(ees) c(aes) | g16(bes8.) a16(f8.) ees4 r | ees'4. 8 d4. c16(bes) |
  c4. 8 bes4 r | aes4. bes16(aes) g4 ees' | f,4. aes16(g) f4 r |
  d'4. 8 8(c) 4 | ees4. 8 4(d) |
  ees4. 8 8(c) aes(f) | d(c') bes(aes) \appoggiatura aes8 g4 r | c4. d8 ees(bes) aes(g) | % 5a
  g8(f) ees(d) ees4 r | g8 bes8 4 8 aes aes(c) |
  c4 bes8(aes) 4(g8) r | ees'4. 8 f(ees) c(aes) | g(bes) aes(f) \appoggiatura f8 ees4 r |
  ees'4 d8(c) c(bes) aes(g) | f4\fermata r bes\fermata r | ees,1 | R |
  \bar "|."
}

dynamicsMelody = {
  \override DynamicTextSpanner.style = #'none
}

words = \lyricmode {
  Cher -- ry ripe, cher -- ry ripe, ripe, I cry;
  Full and fair ones come and buy.
  Cher -- ry ripe, cher -- ry ripe, ripe, I cry;
  Full and fair ones come and buy.

  If so be you ask me where
  They do grow I an -- swer there,
  Where my Ju -- lia’s lips do smile,
  There’s the land of cher -- ry Isle.
  There’s the land of cher -- ry Isle.
  Cher -- ry ripe, cher -- ry ripe, ripe, I cry;
  Full and fair ones come and buy.
  Cher -- ry ripe, cher -- ry ripe, ripe, I cry;
  Full and fair ones come and buy.
  
  Where my Ju -- lia’s lips do smile,
  There’s the land of cher -- ry Isle.
  There plan -- ta -- tions ful -- ly shew,
  All the year where cher -- ries grow.
  All the year where cher -- ries grow.
  Cher -- ry ripe, cher -- ry ripe, ripe, I cry;
  Full and fair ones come and buy.
  Full and fair ones come and buy.
}

wordsAbove = \lyricmode {
  \repeat unfold 46 \skip 1
  Where the Sun -- beams sweet -- ly smile.
  \repeat unfold 46 \skip 1
  Where the Sun -- beams sweet -- ly smile.
}

midiWords = \lyricmode {
  "Cher" "ry " "ripe, " cher "ry " "ripe, " "ripe, " "I " "cry; "
  "\nFull " "and " "fair " "ones " "come " "and " "buy. "
  "\nCher" "ry " "ripe, " cher "ry " "ripe, " "ripe, " "I " "cry; "
  "\nFull " "and " "fair " "ones " "come " "and " "buy. "

  "\nIf " "so " "be " "you " "ask " "me " "where "
  "\nThey " "do " "grow " "I " an "swer " "there, "
  "\nWhere " "my " Ju "lia’s " "lips " "do " "smile, "
  "\nThere’s " "the " "land " "of " cher "ry " "Isle. "
  "\nThere’s " "the " "land " "of " cher "ry " "Isle. "
  "\nCher" "ry " "ripe, " cher "ry " "ripe, " "ripe, " "I " "cry; "
  "\nFull " "and " "fair " "ones " "come " "and " "buy. "
  "\nCher" "ry " "ripe, " cher "ry " "ripe, " "ripe, " "I " "cry; "
  "\nFull " "and " "fair " "ones " "come " "and " "buy. "
  
  "\nWhere " "my " Ju "lia’s " "lips " "do " "smile, "
  "\nThere’s " "the " "land " "of " cher "ry " "Isle. "
  "\nThere " plan ta "tions " ful "ly " "shew, "
  "\nAll " "the " "year " "where " cher "ries " "grow. "
  "\nAll " "the " "year " "where " cher "ries " "grow. "
  "\nCher" "ry " "ripe, " cher "ry " "ripe, " "ripe, " "I " "cry; "
  "\nFull " "and " "fair " "ones " "come " "and " "buy. "
  "\nFull " "and " "fair " "ones " "come " "and " "buy. "
}

pianoRHone = \relative {
  \global
  g''8(bes) 4-! c8(bes) 4-! |
  bes8(ees) 8 \slashedGrace g16 f8 ees4(d) |
  \slashedGrace ees,16 ees'4. d8 \slashedGrace d16 c4 bes | % 1b
  aes8 bes16(aes) g8 aes16(g) f4 bes8 r |
  <g, g'>8(<bes bes'>8)4 <c c'>8(<bes bes'>) 4 |
  <ees ees'>8 ees g f \vo ees4 \grace {f16 ees} d c bes aes | % 1c
  \ov g16(bes aes g aes bes c d) ees(d ees f g ees bes g) |
  ees'16(c aes f) ees8-! d-! f4 ees8 r \section
  <bes ees g>8-. q-. q-. q-. <bes d aes'>-. q-. q-. q-. | % 2a
  <bes ees g>8 8 <c ees f> q <ees g>8-. q-. <d f>-. q-. |
  <ees bes'>8-. q-. q-. q-. <ees c'>-. q-. <ees bes'>-. q-. |
  <ees aes>8 <d aes'> <ees g> q <ees f> q <d bes'> q | % 2b
  <bes ees g>8-. q-. q-. q-. <bes d aes'>-. q-. q-. q-. |
  <bes ees g>8 8 <c ees f> q <ees g>-. q-. <d f>-. q-. |
  <bes ees bes'>8-. q-. q-. q-. <c ees bes'>-. q-. <c ees aes>-. q-. | % 2c
  <ees g>-. q-. <d f>-. q-. ees4 r |
  <ees' ees'>4. 8 <f f'> <ees ees'> <c c'> <aes aes'> |
  <ees' g>8 bes' d, f ees4 r | % 2d
  <g, bes>8-. q-. q-. q-. <f bes> q q q |
  \vo ees'8 ees d d <bes d> q c4 \ov |
  <bes, f' bes>8 8 8 8 8 8 8 8 | % 3a
  <c g' bes>8 8 8 8 <c f bes> q <c f a> q |
  <c g'>8 <d f> q q <c ees f>8-.(q-. q-. q-.) |
  <bes d f>8 8 8 8 <a c f>8 8 8 8 | % 3b
  <bes d f>8 8 8 8 <c ees f>8 8 8 8 |
  <bes d f>8 8 8 8 <a c f> q q q |
  <bes f' bes>8 8 8 8 <c g' bes> q <des g bes> q | % 3c
  <d f bes> q <c ees a> q <d f bes>4 r |
  <bes ees g>8-.(q-. q-. q-.) <bes d aes'>-.(q-. q-. q-.) |
  <bes ees g>8 8 <c ees f> q <ees g> q <d f> q | % 3d
  <ees bes'>8 8 8 8 <ees c'> q <ees bes'> q |
  <ees aes>8 <d aes'> <ees g> q <ees f> q <d bes'> q |
  <bes ees g>8 8 8 8 <bes d aes'> q q q | % 4a
  <bes ees g>8 8 <c f> q <ees g> q <d f> q |
  <bes ees bes'>8 8 8 8 <c ees bes'> q <bes ees aes> q | % 4b
  <ees g>8 8 <d f> q ees ees g bes |
  \vo ees4. 8 d4. 8 |
  c4. 8 bes4. 8 | % 4c
  aes4. 8 \ov <ees g>8-.(q-. <bes ees g>-. q-.) |
  <c ees f>8-.(q-. q-. q-.) <ees f> q <d f> q |
  <des e bes'>8 8 8 8 <c f bes> q <c f aes> q | % 4d
  <ees ges>8 8 8 8 <ees f> q <d f> q |
  <bes ees bes'>8 8 8 8 <c ees bes'> q <c ees aes> q | % 5a
  <d aes'>8 8 <f aes> q q q <ees g> q |
  <c ees f>8 8 <bes d f> q <bes ees g> q q q |
  <aes c g'>8 f' <g, ees'> <f d'> <g ees'> q q q | % 5b
  <g bes des ees>8 8 8 8 <aes c ees> q q q |
  <f aes bes d>8 8 8 8 <g bes ees> q q q | % 5c
  <bes ees bes'>8 8 8 8 <c ees aes> q q q |
  <ees g>8 8 <aes, d f> q <g ees'> q q q |
  <c ees ges>8 8 8 8 <bes ees g> q q q | % 5d
  <bes ees f>4\fermata r <aes d f>\fermata r |
  <g bes ees>8 8 8 8 4 4 |
  <g bes ees>1 |
}

pianoRHtwo = \relative {
  \global \vt
  s1*2 |
  s1*3 |
  s2 \crossStaff {g'8 8 <f aes>4} | s1*2 |
  s1*11 | g8 a bes f f f f f | % 2
  s1*12 |
  s1*4 | r8 g(aes4.) fis8(g4) | g8 e(f4.) d8(e4) | ees8 c d4 s2 | s1*3 | % 4
  s1*12 |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1\p | s1*3 | s1\mf | s1 | s\f | s |
  s1-\markup "Sempre Staccato." | s1*7 | s1\f | s | s\p | s | % 2
  s1*12 |
  s1*4 | s1-\markup\italic "Dolce. esp." | s1*5 | % 4
  s1*8 | s1-\markup\bold\italic Relantando. | s1*3 |
}

pianoLHone = \relative {
  \global
  <ees g bes>8 8 8 8 <f aes bes>8 8 8 8 |
  <g bes ees>8 8 <aes c ees>8 8 <bes ees g>8 8 <bes d f>8 8 |
  <g bes ees>8-!(8-! 8-! 8-!) <aes c ees>-!(q-! <g bes ees>-! q-!) | % 1b
  <f aes d>8 8 <ees g ees'> q <bes' ees> q <bes d> q |
  <ees, g bes>8 8 8 8 <f aes bes> q q q |
  <g bes ees>8 q <aes c ees> q <bes ees>8 8 bes4 |
  <ees, g>2 <f aes>4 <g bes> |
  \vo aes4 g8(f) aes4 g8 r \section |
  \ov ees8 8 8 8 f f f f | g g aes aes bes bes bes, bes | <g g'> q q q <aes aes'> q <g g'> q | % 2a
  <f f'>8 8 <ees ees'> q bes'' bes bes, bes | ees8 8 8 8 f f f f | g g aes aes bes bes bes, bes |
  <g g'>8 8 8 8 <aes aes'> q q q | bes'8 8 bes,8 8 ees-! ees(g bes) | <g bes ees>8 8 8 8 <aes c ees> q q q |
  <bes ees g>8 8 <bes, f' aes> q <ees g>4 r | ees'8(8 8 8) d-.(d-. d-. d-.) | c c bes8 8 f f, f' ees |
  d8-.(d-. d-. d-.) d-.(d-. d-. d-.) | ees8-.(8 e-. e-.) f4 f, | bes-! d-! f-! f,-! | % 3a
  bes4(d f f,) | bes4-! d-! f-! f,-! | bes(d f f,) |
  <d d'>8-. q-. q-. q-. <ees ees'>-. q-. <e e'>-. q-. | <f f'>4 4 <bes bes'>8-.(<aes aes'>-. <g g'>-. <f f'>-.) | ees'8 8 8 8 f f f f |
  g8 g-.(aes-. aes-. bes bes bes, bes) | <g g'>-.(q-. q-. q-.) <aes aes'>-.(q-. <g g'>-. q-.) | <f f'> q <ees ees'> q bes''4 bes, |
  ees8-.(8-. 8-. 8-.) f-.(f-. f-. f-.) | g-.(g-. aes-. aes-.) bes-.(bes-. aes-. aes-.) | % 4a
  <g, g'>8-.(q-. q-. q-.) <aes aes'>-.(q-. q-. q-.) | bes'4 bes, ees8-! ees(g bes) | c4 f, bes ees, |
  aes4 d, g c, | f bes, ees g, | aes a bes bes'8 aes |
  <f, f'>2 <aes aes'> | q <bes bes'>4. <aes aes'>8 |
  <g g'>8-.(q-. q-. q-.) <aes aes'>-.(q-. q-. q-.) | <bes bes'>2 <c c'>4. <bes bes'>8 | <a a'>4 <aes aes'> <g g'> <g, g'> | % 5a
  <aes aes'>4 <bes bes'> <ees ees'>2 | q1 |
  q2 q | <g g'>8-.(q-. q-. q-.) <aes aes'>-.(q-. q-. q-.) | <bes bes'>4 <bes, bes'> <c c'>8 8 8 8 |
  <a a'>2 <bes bes'> | bes'4\fermata r bes\fermata r | <ees, ees'>8 8 8 8 4 4 | 1 |
}

pianoLHtwo = \relative {
  \global \vt
  s1*2 |
  s1*3 |
  s1*2 aes,4 bes4 4 ees8 r |
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = single
  }
  \score {
    \unfoldRepeats
    <<
      <<
        \new ChoirStaff
        <<
          \new Staff = melody \with {
          }
          <<
            \new Dynamics \TempoTrack
            \new Dynamics \with {alignAboveContext = melody} \dynamicsMelody
            \new Voice \RehearsalTrack
            \new Voice = melody \melody
            \addlyrics \words
            \new Lyrics \with {alignAboveContext = melody} \lyricsto melody \wordsAbove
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
                 \consists Span_stem_engraver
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
    \unfoldRepeats
    <<
      <<
        \new ChoirStaff
        <<
          \new Staff = melody \with {
          }
          <<
            \new Dynamics \TempoTrack
            \new Dynamics \with {alignAboveContext = melody} \dynamicsMelody
            \new Voice \RehearsalTrack
            \new Voice = melody \melody
            \addlyrics \words
            \new Lyrics \with {alignAboveContext = melody} \lyricsto melody \wordsAbove
          >>
        >>
        \new PianoStaff
        <<
          \new Staff = pianorh \with {
          }
          <<
            \magnifyStaff #4/7
            \new Voice \pianoRHone
            \new Voice \pianoRHtwo
          >>
          \new Dynamics \teeny \dynamicsPiano
          \new Staff = pianolh \with {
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
                 \consists Span_stem_engraver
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
    \unfoldRepeats
%   \articulate
    <<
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
