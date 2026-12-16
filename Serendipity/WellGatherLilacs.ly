\version "2.27.6"

\include "../kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "We’ll Gather Lilacs"
  subtitle    = "from “Perchance to Dream”"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Ivor Novello"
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
  \tempo "Andante con moto" 4=120
  \set Score.tempoHideNote = ##t
  s4
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
%  \mark \markup { \box "1a" } s2.*4
  \textMark \markup { \box "1a" } s1*4
  \textMark \markup { \box "1b" } s1*4 \break
  \repeat volta 2 {
    \textMark \markup { \box "1c" } s1*4
    \textMark \markup { \box "1d" } s1*4
    \textMark \markup { \box "2a" } s1*4
    \textMark \markup { \box "2b" } s1*4
    \textMark \markup { \box "2c" } s1*4
    \textMark \markup { \box "2d" } s1*4
    \textMark \markup { \box "3a" } s1*4
    \textMark \markup { \box "3b" } s1*4
    \textMark \markup { \box "3c" } s1*4
    \textMark \markup { \box "3d" } s1*4
    \textMark \markup { \box "4a" } s1*4
    \textMark \markup { \box "4b" } s1*4
    \textMark \markup { \box "4c" } s1*5
    \alternative {
      {\textMark \markup { \box "4d" } s1*3}
      {s1*3}
    }
  }
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
}

soprano = \relative {
  \global
  R1*8 |
  \repeat volta 2 {
    \section
    r4 f' g a | bes c g2 | r4 f g a | bes c g2 |
    r4 f g a | bes2. a4 | c2. 4 | g1 |
    r4 f g a | bes c g2 | r4 a b c | d e b2 | % 2a
    r4 a b c | g2 g | 4 c,4 2~ | 1 |
    r4 ees g bes | d a a c | c1 | r4 g g bes |
    bes2. a4 | f2. g4 | 2. c,4 | 1 \section |
    r4^\markup\bold REFRAIN f f f | g f e d | bes'2. a4 | g1 | % 3a
    r4 g g g | a g f e | d'2. c4 | a1 |
    r4 bes4 4 4 | a g a bes | c2. f,4 | e1 |
    r4 d bes d | f2 a | c1~ | c |
    r4 f, f f | g f e d | bes'2. a4 | g1 | % 4a
    r4 g g g | a g f e | d'2. c4 | a1 |
    r4 bes4 4 4 | c bes a g | f'2. e4 | c1 | r4 bes a bes |
    \alternative {
      {d,2 e | f1~ | 2. r4 |}
      { d'2 e | f1~ | 2 r}
    }
  }
  \bar "|."
}

wordsOne = \lyricmode {
  \stanza "1."
  Al -- though you’re far a -- way
  And life is sad and grey
  I have a scheme, a dream to try
  I’m think -- ing, dear, of you
  And all I meant to do
  When we’re to -- geth -- er you and I
  We’ll soon for -- get our care and pain
  And find such love -- ly things to share a -- gain.
}

wordsTwo = \lyricmode {
  \stanza "2."
  We’ll learn to love a -- new
  The sim -- ple joys we knew
  And shared to -- geth -- er
  night and day
  We’ll watch with -- out a sigh
  The mo -- ments speed -- ing by
  When life is free­ and hearts are gay
  My drean is here for you to share
  And in my heart my dream be -- comes a prayer.
}

chorus = \lyricmode {
  We’ll gath -- er li -- lacs in the spring a -- gain
  And walk to -- geth -- er down an Eng -- lish lane
  Un -- til our hearts have learned to sing a -- gain
  When you come home once more.
  And in the eve -- ning by the fire -- light’s glow
  You’ll hold me close and nev -- er let me go
  Your eyes will tell me all I want to know
  When you come home once more.
}

wordsMidi = \lyricmode {
  "Al" "though " "you’re " "far " a "way "
  "\nAnd " "life " "is " "sad " "and " "grey "
  "\nI " "have " "a " "scheme, " "a " "dream " "to " "try "
  "\nI’m " think "ing, " "dear, " "of " "you "
  "\nAnd " "all " "I " "meant " "to " "do "
  "\nWhen " "we’re " to geth "er " "you " "and " "I "
  "\nWe’ll " "soon " for "get " "our " "care " "and " "pain "
  "\nAnd " "find " "such " love "ly " "things " "to " "share " a "gain.\n"

  "\nWe’ll " gath "er " li "lacs " "in " "the " "spring " a "gain "
  "\nAnd " "walk " to geth "er " "down " "an " Eng "lish " "lane "
  "\nUn" "til " "our " "hearts " "have " "learned " "to " "sing " a "gain "
  "\nWhen " "you " "come " "home " "once " "more. "
  "\nAnd " "in " "the " eve "ning " "by " "the " fire "light’s " "glow "
  "\nYou’ll " "hold " "me " "close " "and " nev "er " "let " "me " "go "
  "\nYour " "eyes " "will " "tell " "me " "all " "I " "want " "to " "know "
  "\nWhen " "you " "come " "home " "once " "more.\n"

  "\nWe’ll " "learn " "to " "love " a "new "
  "\nThe " sim "ple " "joys " "we " "knew "
  "\nAnd " "shared " to geth "er "
  "\nnight " "and " "day "
  "\nWe’ll " "watch " with "out " "a " "sigh "
  "\nThe " mo "ments " speed "ing " "by "
  "\nWhen " "life " "is " "free­ " "and " "hearts " "are " "gay "
  "\nMy " "drean " "is " "here " "for " "you " "to " "share "
  "\nAnd " "in " "my " "heart " "my " "dream " be "comes " "a " "prayer.\n"

  "\nWe’ll " gath "er " li "lacs " "in " "the " "spring " a "gain "
  "\nAnd " "walk " to geth "er " "down " "an " Eng "lish " "lane "
  "\nUn" "til " "our " "hearts " "have " "learned " "to " "sing " a "gain "
  "\nWhen " "you " "come " "home " "once " "more. "
  "\nAnd " "in " "the " eve "ning " "by " "the " fire "light’s " "glow "
  "\nYou’ll " "hold " "me " "close " "and " nev "er " "let " "me " "go "
  "\nYour " "eyes " "will " "tell " "me " "all " "I " "want " "to " "know "
  "\nWhen " "you " "come " "home " "once " "more. "
}

pianoRHone = \relative {
  \global \vo
  r4 f''4(4 4 | g f e d) | r bes'4(4 4 | <c, c'> <bes bes'> <a a'> <g g'>) |
  \ov <d' f a d>2.(<c f a c>4) | <bes ees bes'>2.(<a a'>4 | % 1b
  <g bes d f>1\arpeggio)( | <g bes c g'>\arpeggio\fermata) |
  \repeat volta 2 {
    \section
    \*2 {r4 <a, c f>4(<bes d g> <c e a> | <d f bes> <e g c> <bes d g>2) |} % 1c
    r4 \vo f'(g a \ov | <c, ees bes'>2. <c ees a>4 | % 1d
    <bes f' g c>2.\arpeggio c'4 | <bes, d g>1) |
    r4 <a c f>(<bes d g> <c e a> | <d f bes> <e g c> <bes d g>2) | % 2a
    r4 <c e a>(<d e b'> <e a c> | <f a c> <gis e'> \vo <d b'>2) |
    r4 a'(b c | <d, g>2 q | \ov <c e g>4 <e, g c>4 2) | % 2b
    <a e'>4^(<g c> \vo a' g) |
    r4 ees(g bes | d a a c | \ov <d, f g c>1) | r4 <d f g> q <f g bes> | % 2c
    <cis g' bes>2. <cis g' a>4 \vo | f2. g4 | % 2d
    \ov <bes, d g>2. <e, bes' c>4 | \vo <bes' c>1 \section |
    r4 f'(f f | g f e d \ov <bes f' bes>2. <c f a>4 | <d f g>1) | % 3a
    \vo r4 g(g g | a g f e | \ov <ees g d'>2. <ees g c>4 | \vo <c a'>1) |
    r4 bes'4(4 4 | a g a bes | \ov <c, f c'>2. <c f>4 | <b e>1) |
    r4 <bes d>(<g bes> <bes d> | <bes d f>2 <bes d f a>) \vo | % 3d
    r4 <c' e a>4-- q-- <a c e>-- |
    \ov <c, e gis>-- <c' e gis>-- q-- <gis c e>-- |
    \vo r4 f(f f | g f e d | \ov <bes f' bes>2. <c f a>4 | <d f g>1) | % 4a
    \vo r4 g(g g | a g f e \ov | <ees g d'>2. <ees g c>4 | \vo <c a'>1) |
    r4 bes'4(4 4 | c bes a g | \ov <f a c f>2. <f a c e>4 | <c e a c>1) % 4c
    \vo r4 <d f bes>(<d f a> <d f bes> |
    \alternative {
      {<f, d'>2 e' | f4) c'(f d) | bes4(4 <a d> <g c>) |}
      {<f d'>2(<e e'> | \ov <f a c f>4) <d f c'> <a' c d f> <c d f a> | <f a c f>2.\arpeggio r4 |}
    }
  }
}

pianoRHtwo = \relative {
  \global \vt
  <f' c'>1 | <f b> | <f bes> | g'2 <c, e> |
  s1*4 |
  \repeat volta 2 {
    s1*4 |
    s4 <a, c>2. | s1*3 |
    s1*3 | s2 f'4 e | % 2a
    <c e>2 2 | c4(b a b) | s1 | s2 e |
    <bes ees>1 | <ees f> | s1*2 |
    s1 | c4(b a b) | s1 | f2 g |
    <a c>1 | <a d> | s1*2 | % 3a
    c1 | <c e>2 <bes c> | s1 | ees2(d) |
    <bes d>1 | des | s1*2 |
    s1*2 | <e a c>1 | s1 |
    <a, c>1 | <a d> | s1*2 | % 4a
    c1 | <c e>2 <bes c> | s1 | ees2(d) |
    <bes d>1 | <des f>2 4 4 | s1*2 | <f, bes>1 |
    \alternative {
      {c'4(bes) <a c>(<g bes>) | <a c>2 <f' a> | f e |}
      {c'4(bes) <a c>(<g bes>) | s1*2 |}
    }
  }
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1\mf | s1*7 |
  \repeat volta 2 {
    s4\mp s2.\< | s4\! s2.\> | s4\! s2.\< | s4\! s2.\> | % 1c
    s4\! s2.\< | s2. s4\! | s1 | s4 s2.\> |
    s4\! s2.\< | s2 s\> | s4\! s2.\< | s2 s\! | % 2a
    s2. s4\> | s2 s\! | s1 | s2\< s\> |
    s1\! | s1*3 |
    s1*3 | s1-\markup\italic rall. |
    s1\omit\p-\markup{\dynamic p - \dynamic mf} | s1 | s2. s4\< | s4 s2.\> | % 3a
    s1\! | s1*3 |
    s1*4 |
    s1 | s1\< | s4 s2.\! | s4 s2.\> |
    s4 s2.\! | s1 | s2. s4\< | s4 s2.\> | % 4a
    s1\! | s\< | s\! | s2\< s\> |
    s1\! | s1*4 |
    \alternative {
      {s1 | s4 s2.\< | s4\! \after 2. \! s2.\> |}
      {s1 | s1\< | s2.\> s4\! |}
    }
  }
}

pianoLHone = \relative {
  \global
  <a c>1 | <aes d> | <g d'> | <bes e> |
  a,8(f' a c f2) | fis,,8(ees' fis c' ees2) | % 1b
  f,,8(d' f g bes d f4) | c,,8(g' e' g bes d c4\fermata) \section |
  \repeat volta 2 {
    \section
    <f,, c'>1~ | 2. c'4 | a1~ | 2. c4 | % 1c
    r4 c2. | r4 c2 4 | g(c c'2) | c,,4(g' e' c) |
    <f, c'>1~ | 2. c'4 | <a e'>1 | a4 s \vo a' gis | % 2a
    \ov <a, e'>2 <d fis> | <g, f'> q | c,4(g' e' c) | g' e c'2 |
    <c, g'>1 | <f, c' a'> | bes,4(f' d' f | c' bes4 4 d) |
    a,4 e' cis' e, | <d a'>2 <g, f'> | <c f>4 c2 4 | d(c) e(c) \section |
    <f, c'>1 | d4(a' f' a,) | d,(bes' f' c) | b(d g f) | % 3a
    <bes, e>1 | bes4(c g' c,) | a(ees' a g) | \vo g2(fis) |
    \ov <g, f'>1 | \vo f'2. g4 \ov | a,4(c a' a,) | gis(d' gis d) |
    \vo r4 f2 4 | s1 | r4 <c' e>-- q-- <a c>-- | \ov c,,-- <bes'' c e>-- q-- <c, bes'>-- |
    <f, c'>1 | d4(a' f' a,) | d,(bes' f' c) | b(d g f) | % 4a
    <bes, e>1 | bes4(c g' c,) | a(ees' a g) \vo | g2(fis) |
    \ov <g, f'>1 | \vo f'4(g a bes) | r a(c e) | r e,(b' a) | r bes(a bes) |
    \alternative {
      {\ov g,2 <c, c'> | <f c'> <d' a'> | <g d'> <c, bes'> |}
      {<g d' bes'>2\arpeggio <c bes'> | <f,, f'>4 <c'' a'> <a' c d> <c d f> | <f, c' a'>2.\arpeggio r4 |}
    }
  }
}

pianoLHtwo = \relative {
  \global \vt
  s1*8 |
  \repeat volta 2 {
    s1*4 | f,1 | fis | s1*2 |
    s1*3 | s4 e'~2 | s1*12 | % 2
    s1*7 | d1 | s bes | s1*2 | g1~ | \ov 4 2 4 \vt | c,1 | s |
    s1*7 | d'1 | s | bes | <c, c'> | <a a'> | <g' d'> |
    \alternative { {s1*3} {s1*3} }
  }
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
                                % Single soprano staff
        \new Staff = soprano \with {
          instrumentName = #"Soprano"
          shortInstrumentName = #"S"
          \accidentalStyle Score.modern
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
          \new Voice \TempoTrack
          \new Voice \RehearsalTrack
          \new Voice \soprano
          \addlyrics {\wordsOne \chorus \lyricmode {home once more.}}
          \addlyrics \wordsTwo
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
        \consists Span_arpeggio_engraver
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
    output-suffix = single
  }
  \score {
   \unfoldRepeats
    <<
      <<
                                % Single soprano staff
        \new Staff = soprano \with {
          instrumentName = #"Soprano"
          shortInstrumentName = #"S"
          \accidentalStyle Score.modern
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
          \new Voice \TempoTrack
          \new Voice \RehearsalTrack
          \new Voice \soprano
          \addlyrics {\wordsOne \chorus \wordsTwo \chorus}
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
        \consists Span_arpeggio_engraver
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

#(set-global-staff-size 19)

\book {
  \paper {
    output-suffix = single-melody
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
                                % Single soprano staff
        \new Staff = soprano \with {
          instrumentName = #"Soprano"
          shortInstrumentName = #"S"
          \accidentalStyle Score.modern
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
          \new Voice \TempoTrack
          \new Voice \RehearsalTrack
          \new Voice \soprano
          \addlyrics {\wordsOne \chorus \wordsTwo \chorus}
        >>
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
        \consists Span_arpeggio_engraver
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

#(set-global-staff-size 19)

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
%   \articulate
    <<
      <<
                                % Single soprano staff
        \new Staff = soprano \with {
          instrumentName = #"Soprano"
          shortInstrumentName = #"S"
          \accidentalStyle Score.modern
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
          \new Voice \TempoTrack
          \new Voice \RehearsalTrack
          \new Voice \soprano
          \addlyrics {\wordsOne \chorus \wordsTwo \chorus}
        >>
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
        \consists Span_arpeggio_engraver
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
    output-suffix = midi
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
                                % Single soprano staff
        \new Staff = soprano \with {
          instrumentName = #"Soprano"
          shortInstrumentName = #"S"
          midiInstrument = "choir aahs"
          \accidentalStyle Score.modern
        }
        <<
          \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
          \new Voice \TempoTrack
          \new Voice \RehearsalTrack
          \new Voice \soprano
          \addlyrics \wordsMidi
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
