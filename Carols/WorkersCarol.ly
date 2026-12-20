\version "2.27.6"

\include "../kjp.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "Workers Carol"
%  subtitle    = "Sankey No. X"
%  subsubtitle = "Sankey 880 No. Y"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = \markup\smallCaps "Paul Petrocokino (c. 1942)"
%  arranger    = "arranger"
%  opus        = "opus"

%  poet        = \markup\smallCaps "poet"
  piece       = \markup\smallCaps "WORKERS” CAROL"
  metre       = \markup\smallCaps "7 7. 7 5. 77. 66 irregular"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

global = {
  \key c \major
  \time 4/4
}

RehearsalTrack = {
% \set Score.currentBarNumber = #5
  \textMark \markup { \box \bold "A" } s1*5
  \textMark \markup { \box \bold "B" } s1*5
  \textMark \markup { \box \bold "C" } s1*6
}

TempoTrack = {
  \set Score.tempoHideNote = ##t
  \tempo 4=120
}

soprano = \relative {
  e'4 c8 d e4 f | g2 2 \caesura | a4 f8 g a4 b | c2 2 \caesura | c4 d8 c b4 c |
  a2 g \caesura | % B
  \tag #'dash    {f4 \slurDashed g8(f) \slurSolid e4 a |}
  \tag #'v1      {f4             g8(f)            e4 a |}
  \tag #'(v2 v3) {f4             g8 f             e4 a |}
  d,1 \caesura |
  \tag #'dash    {e4 \slurDashed c8(d) \slurSolid e4 f |}
  \tag #'(v2 v3) {e4             c8(d)            e4 f |}
  \tag #'v1      {e4             c8 d             e4 f |}
  g2 2 \caesura |
  \tag #'dash    {a4 \slurDashed f8(g) \slurSolid a4 b |} % C
  \tag #'(v1 v2) {a4             f8(g)            a4 b |}
  \tag #'v3      {a4             f8 g             a4 b |}
  c2 2 \caesura |
  \tag #'dash    {c4 \slurDashed d8(c) \slurSolid b4 c |}
  \tag #'(v1 v3) {c4             d8(c)            b4 c |}
  \tag #'v2      {c4             d8 c             b4 c |}
  a2 g \caesura | e8 f g4 e d | c1 |
}

alto = \relative {
  c'4 8 8 4 4 | c(b) c(e) | f4 8 8 4 4 | 4(e8 d) e2 | 4 d8 d g(f) g4 |
  e4(d) b(c) | % B
  \tag #'dash    {a \slurDashed d8(d) \slurSolid c4 c |}
  \tag #'v1      {a             d4               c4 c |}
  \tag #'(v2 v3) {a             d8 d             c4 c |}
  c(b8 a b2) |
  \tag #'dash    {c4 \slurDashed 8(8) \slurSolid 4 4 |}
  \tag #'(v2 v3) {c4             4               4 4 |}
  \tag #'v1      {c4             8 8             4 4 |}
  4(b) c(e) |
  \tag #'dash    {f4 \slurDashed 8(8) \slurSolid 4 4 |} % C
  \tag #'(v1 v2) {f4             4               4 4 |}
  \tag #'v3      {f4             8 8             4 4 |}
  4(e8 d) e2 |
  \tag #'dash    {e4 \slurDashed d8(d) \slurSolid g8(f) g4 |}
  \tag #'(v1 v3) {e4             d4               g8(f) g4 |}
  \tag #'v2      {e4             d8 d             g8(f) g4 |}
  e(d) b(c) | c8 8 4 4 b | a(b8 a g2) |

}

tenor = \relative {
  g4 e8 8 a4 a | d,4(g8 f) e4(g) | f4 a8 a d4 d | c2 g | a4 8 8 d4 c |
  c2 g | % B
  \tag #'dash    {a4 \slurDashed g8(8) \slurSolid 4 f |}
  \tag #'v1      {a4             g4               4 f |}
  \tag #'(v2 v3) {a4             g8 8             4 f |}
  d2.(g4) |
  \tag #'dash    {g \slurDashed e8(e) \slurSolid  a4 a |}
  \tag #'(v2 v3) {g             e4                a4 a |}
  \tag #'v1      {g             e8 e              a4 a |}
  d,(g8 f) e4(g) |
  \tag #'dash    {f4  \slurDashed a8(a) \slurSolid d4 d |} % C
  \tag #'(v1 v2) {f,4             a4               d4 d |}
  \tag #'v3      {f,4             a8 a             d4 d |}
  a(g8 f) g2 |
  \tag #'dash    {a4 \slurDashed 8(8) \slurSolid d4 c |}
  \tag #'(v1 v3) {a4             4               d4 c |}
  \tag #'v2      {a4             8 8             d4 c |}
  2 g | a8 a g4 a g8(f) | 4(g8 f e2) |
}

bass = \relative {
  c4 8 8 a4 a | g2 c | f4 8 8 d4 g | c,2 2 | a'4 f8 f g4 e |
  f2 4(d) | % B
  \tag #'dash    {d  \slurDashed b8(b) \slurSolid c4 f, |}
  \tag #'v1      {d'             b4               c4 f, |}
  \tag #'(v2 v3) {d'             b8 b             c4 f, |}
  g1 |
  \tag #'dash    {c4 \slurDashed 8(8) \slurSolid a4 a |}
  \tag #'(v2 v3) {c4             4               a4 a |}
  \tag #'v1      {c4             8 8             a4 a |}
  g2 c |
  \tag #'dash    {f4 \slurDashed 8(8) \slurSolid d4 g |} % C
  \tag #'(v1 v2) {f4             4               d4 g |}
  \tag #'v3      {f4             8 8             d4 g |}
  c,2 c |
  \tag #'dash    {a'4 \slurDashed f8(f) \slurSolid g4 e |}
  \tag #'(v1 v3) {a4              f4               g4 e |}
  \tag #'v2      {a4              f8 f             g4 e |}
  f2 4(e) | a,8 8 <e e'>4 <f f'> <g g'> | c1 |
}

chorus = \lyricmode {
}

chorusMen = \lyricmode {
}

verses = 3

wordsOne = \lyricmode {
  \stanza "1."
  Cold -- ly the night winds wing -- ing,
  soft -- ly the shep -- herd’s sing -- ing,
  hark, O you men of bat -- tle,
  Mar -- y’s child is born.
  No \nom room but \yesm in a man -- ger,
  come, thou love -- ly stran -- ger,
  born a -- mong the cat -- tle,
  Lord of the Christ -- mas morn.
}
  
wordsTwo = \lyricmode {
  \stanza "2."
  Fierce -- ly the blast fires burn -- ing,
  cease -- less the wheels a- turn -- ing,
  have you no room, who lab -- our
  on \nom the ass -- emb -- ly- line? \yesm
  Mar -- y’s son be -- side you
  brings his grace to guide you:
  yea, \nom come, thou \yesm heaven -- ly neigh -- bour,
  en -- ter this heart of mine.
}
  
wordsThree = \lyricmode {
  \stanza "3."
  Fount of the na -- tion’s heal -- ing,
  Sec -- ret of peace re -- veal -- ing,
  through the world’s dark -- ness lead us
  till \nom thy new \yesm day we see.
  Crown and cross and cra -- dle,
  \nom scep -- tre and \yesm scourge and sta -- ble,
  tears and tri -- umph speed us
  on to thy vic -- to -- ry.
}
  
wordsMidi = \lyricmode {
  \stanza "1."
  "Cold" "ly " "the " "night " "winds " wing "ing, "
  "\nsoft" "ly " "the " shep "herd’s " sing "ing, "
  "\nhark, " "O " "you " "men " "of " bat "tle, "
  "\nMar" "y’s " "child " "is " "born. "
  "\nNo " "room " "but " "in " "a " man "ger, "
  "\ncome, " "thou " love "ly " stran "ger, "
  "\nborn " a "mong " "the " cat "tle, "
  "\nLord " "of " "the " Christ "mas " "morn.\n"

  \stanza "2."
  "\nFierce" "ly " "the " "blast " "fires " burn "ing, "
  "\ncease" "less " "the " "wheels " a turn "ing, "
  "\nhave " "you " "no " "room, " "who " lab "our "
  "\non " "the " ass emb ly "line? "
  "\nMar" "y’s " "son " be "side " "you "
  "\nbrings " "his " "grace " "to " "guide " "you: "
  "\nyea, " "come, " "thou " heaven "ly " neigh "bour, "
  "\nen" "ter " "this " "heart " "of " "mine.\n"

  \stanza "3."
  "\nFount " "of " "the " na "tion’s " heal "ing, "
  "\nSec" "ret " "of " "peace " re veal "ing, "
  "\nthrough " "the " "world’s " dark "ness " "lead " "us "
  "\ntill " "thy " "new " "day " "we " "see. "
  "\nCrown " "and " "cross " "and " cra "dle, "
  "\nscep" "tre " "and " "scourge " "and " sta "ble, "
  "\ntears " "and " tri "umph " "speed " "us "
  "\non " "to " "thy " vic to "ry. "
}

wordsMidiMen = \lyricmode {
}

\book {
  \paper {
    output-suffix = midi
  }
  \score {
%    \articulate
        \new ChoirStaff <<
                                % Soprano staff
          \new Staff = soprano
          <<
            \new Voice { \repeat-verses \verses \RehearsalTrack }
            \new Voice { \repeat-verses \verses \TempoTrack     }
            \new Voice { \global \repeat-verses \verses \soprano \bar "|." }
            \addlyrics \wordsMidi
          >>
                                % Alto staff
          \new Staff = alto
          <<
            \new Voice { \global \repeat-verses \verses \alto \bar "|." }
          >>
                                % Tenor staff
          \new Staff = tenor
          <<
            \clef "treble_8"
            \new Voice { \global \repeat-verses \verses \tenor }
            \addlyrics \wordsMidiMen
          >>
                                % Bass staff
          \new Staff = bass
          <<
            \clef "bass"
            \new Voice { \global \repeat-verses \verses \bass }
          >>
        >>
    \layout { \context { \Staff autoBeaming = ##f } }
    \midi { \context { \Staff autoBeaming = ##f } }
  }
}

#(set-global-staff-size 20)

\book {
  \paper {
    output-suffix = repeat
  }
  \score {
        \new ChoirStaff <<
                                  % Joint soprano/alto staff
          \new Staff = women \with { }
          <<
            \new Voice \RehearsalTrack
            \new Voice \TempoTrack
            \new NullVoice = "aligner" \keepWithTag #'dash \soprano
            \new Voice { \global \vo \keepWithTag #'dash \soprano \bar "|." }
            \new Voice { \global \vt \keepWithTag #'dash \alto }
            \new Lyrics \lyricsto "aligner" { \wordsOne \chorus }
            \new Lyrics \lyricsto "aligner"   \wordsTwo
            \new Lyrics \lyricsto "aligner"   \wordsThree
          >>
                                  % Joint tenor/bass staff
          \new Staff = men \with { }
          <<
            \clef "bass"
            \new Voice { \global \vo \keepWithTag #'dash \tenor }
            \new Voice { \global \vt \keepWithTag #'dash \bass }
            \new NullVoice = alignerT { \keepWithTag #'dash \tenor }
          >>
          \new Lyrics \with {alignAboveContext = men} \lyricsto alignerT \chorusMen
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

singlescore = {
        \new ChoirStaff <<
                                  % Joint soprano/alto staff
          \new Staff = women \with { }
          <<
            \new Voice { \repeat-verses \verses \RehearsalTrack }
            \new Voice { \repeat-verses \verses \TempoTrack }
            \new NullVoice = "aligner" { \repeat-verses \verses \soprano }
            \new Voice { \global \vo \repeat-verses \verses \soprano \bar "|." }
            \new Voice { \global \vt \repeat-verses \verses { \alto \nl } \bar "|." }
            \new Lyrics \lyricsto "aligner" { \wordsOne   \chorus
                                              \wordsTwo   \chorus
                                              \wordsThree \chorus
                                            }
          >>
                                  % Joint tenor/bass staff
          \new Staff = men \with { }
          <<
            \clef "bass"
            \new Voice { \global \vo \repeat-verses \verses { \tenor \nl } }
            \new Voice { \global \vt \repeat-verses \verses \bass }
            \new NullVoice = alignerT { \repeat-verses \verses \tenor }
          >>
          \new Lyrics \with {alignAboveContext = men} \lyricsto alignerT { \repeat unfold \verses \chorusMen }
        >>
}

\book {
  \paper {
    output-suffix = single
  }
  \score {
    \singlescore
    \layout {
      #(layout-set-staff-size 20)
      indent = 1.5\cm
      \pointAndClickOff
      \context { \Staff
                 \RemoveAllEmptyStaves
                 autoBeaming = ##f
      }
    }
  }
}

\book {
  \paper {
    output-suffix = singlepage
  }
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
    \singlescore
    \layout {
      #(layout-set-staff-size 20)
      indent = 1.5\cm
      \pointAndClickOff
      \context { \Staff
                 \RemoveAllEmptyStaves
                 autoBeaming = ##f
      }
    }
  }
}
