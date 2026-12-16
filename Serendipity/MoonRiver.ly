 \version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Moon River"
  subtitle    = \markup { from \italic "Breakfast at Tiffany’s" }
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Henry Mancini"
%  arranger    = "arranger"
%  opus        = "opus"

  poet        = "Johnny Mercer"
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
  s2.*2 | c2. | a:m | f |
  c2./e | f | c/e | b:m7^5 |
  e2.:7 | a:m | c:7/g | g | bes:9^5 |
  a2:m a4:m/g | fis:m7^5 | b2:7 | e4:m7 a2:7 | d4:m7 g2:7 |
  c2. | a:m | f | c/e | f | % 45a
  c2./e | b:m7^5 | e:7 | a:m | a:m/g |
  fis:m7^5 | f:13 | c/e | f |
  c2./e | f | c/e | a:m |
  d2.:m7 | g:7 | c | f2:7 bes4:9 | c2.:maj9 |
}

melody = \relative {
  \global \vo
  R2.*2 | g'2. | d'4 c2 | b4. a8 g f |
  g2 c,4 | b'4. a8 g f | g2 c,4 | d2.~ |
  d2 e4 | c2. | g'4 e4. d8 | c2. | g'4 e4. d8 |
  c4 e g | c4 b4. a8 | b4 a4. g8 | a2. |
  g2. | d'4 c2 | b4. a8 g f | g2 c,4 | b'4. a8 g f |
  g2 c,4 | d2.~ | 2 e4 | c2. | e2 g4 |
  c2. | d2 c4 | g2.~ | 4 b8 a g f |
  g2.~ | 8 c, b' a g f | g2. | c, |
  f4 d2~ | 2 e4 | c2. | r8 c8 b' a g f | <b, d g>2.\arpeggio\fermata |
  \bar "|."
}

nom  = {   \set ignoreMelismata = ##t }
yesm = { \unset ignoreMelismata       }

words = \lyricmode {
  Moon Riv -- er wid -- er than a mile:
  I’m cross -- ing you in style some -- day. __
  Old dream -- mak -- er, you heart -- break -- er,
  wher -- ev -- er you’re go -- in’,
  I’m go -- in’ your way:
  Two drift -- ers, off to see the world.
  There’s such a lot of world to see. __
  We’re af -- ter the same rain -- bow’s end __
  Wait -- in’ ’round the bend, __
  my Huck -- le -- ber -- ry friend,
  Moon Riv -- er __ and me.
}

wordsMidi = \lyricmode {
  "Moon " Riv "er " wid "er " "than " "a " "mile: "
  "\nI’m " cross "ing " "you " "in " "style " some "day. " 
  "\nOld " dream mak "er, " "you " heart break "er, "
  "\nwher" ev "er " "you’re " go "in’, "
  "\nI’m " go "in’ " "your " "way: "
  "\nTwo " drift "ers, " "off " "to " "see " "the " "world. "
  "\nThere’s " "such " "a " "lot " "of " "world " "to " "see. " 
  "\nWe’re " af "ter " "the " "same " rain "bow’s " "end " 
  "\nWait" "in’ " "’round " "the " "bend, " 
  "\nmy " Huck le ber "ry " "friend, "
  "\nMoon " Riv "er "  "and " "me. "
}

pianoRHtwo = \relative {
  \global \vt
  R2.*2 \section | e'2. | e | f2 r4 |
  r4 d c | f2 r4 | r d c | b2.~ |
  b2. | s | c | s | e4 c2 |
  c4 c <c e> | e dis2 | d4 cis2 | c4 b8 <b d> <d f> <f aes> |
  e2. | e | f2 r4 | r d c | f2 r4 |
  r4 d c | b2.~ | b | s | c |
  <e a>2. | <ees a> | s | s |
  s2. | r4 g8 f e d | e2. | s |
  r4 r <a, c> | r <a b> <aes b> | s2. | r8 c~2 | s2. |
}

pianoLHone = \relative {
  \global \vo
  c,8(g' e'4 g,) | c,8(g' e'4 g,) \section | c,8(g' e'4) b | a8( e' a4) g, | f8(c' a'2) |
  e,8(c' g'2) | f,8(c' a'2) | e,8(c' g'2) | b,8(f' a f a f) |
  e,8(b' gis' b, fis' b,) | a8(e' a4 a,) | g8(e' bes'4 g,) | f8(c' a'4 f,) | <bes d aes'>2.\arpeggio |
  a2 g4 | <fis a'>4\arpeggio ~ <b a'>2 | <e, g'>4\arpeggio ~ <a g'>2 | <d, f'>4\arpeggio ~ <g f'>2 |
  c,8(g' e'4) b | a8(e' a4) g, | f8( c' a'2) | e,8(c' g'2) | f,8(c' a'2) | % 45a
  e,8(c' g'2) | b,8(f' a f a f) | e,(b' gis' b, gis' b,) | a8(e' a4 e) | g,8(e' a4 e) |
  fis,8(e' a4 fis,) | f8(c' f g a4) | e,8(c' g'4 e,) | f8(c' a'2) |
  e,8(c' g'4 e,) | f8(c' a'2) | e,8(c' g'4 b,) | a8(e' a4 a,) |
  d,8(a' d e f4) | g,4~<g f'>2 | c,8(g' e'4 g,) | f8(c' <ees a>4 <bes aes'>) |
  <c, g' e'>2.\arpeggio\fermata |
}

pianoLHtwo = \relative {
  \global \vt \tiny
  c,2. | c \section | c2 b'4 | a2 g4 | f2. |
  e2. | f | e | b' |
  e,2. | a | g | f | b |
  a2 g4 | fis b f | e a ees | d g2 |
  c2 b4 | a2 g4 | f2. | e | f | % 45a
  e2. | b' | e, | a | g |
  f2. | f | e | f |
  e2. | f | e | f |
  d2. | g | c, | f | c |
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
            \addlyrics \words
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
            \addlyrics \words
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
            \addlyrics \wordsMidi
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
