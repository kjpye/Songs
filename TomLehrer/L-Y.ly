\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "L~Y"
  subtitle    = \markup {"(from" \italic "The Electric Company" ")"}
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Tom Lehrer"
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
  \global
  \tempo "Rapid-LY" 4=120
  \set Score.tempoHideNote = ##t
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \textMark \markup\box "1a" s1*3 s2.
  \textMark \markup\box "1b" s4
  \repeat volta 3 {
    s1*3
    \textMark \markup\box "1c" s1*3
    \textMark \markup\box "2a" s1*4
    \textMark \markup\box "2b" s1*4
    \textMark \markup\box "2c" s1*4
  }
  \break
  \repeat volta 3 {
    \textMark \markup\box "3a" s1*3
    \textMark \markup\box "3b" s1*3
    \textMark \markup\box "3c" s1*4
    \textMark \markup\box "4a" s1*4
    \textMark \markup\box "4b" s1*4
  }
  \break
  \textMark \markup\box "4c" s1*3
  \textMark \markup\box "5a" s1*3
  \textMark \markup\box "5b" s1*4
  \textMark \markup\box "5c" s1*4
  \textMark \markup\box "5d" s1*4
}

ChordTrack = \chordmode {
  s1*3 | s2. c4:m
  \repeat volta 3 {
    f2:m g:7 | c1:m | f2:m g:7 |
  }
  \repeat volta 3 {
  }
}

melodyA = \relative {
  \global
  R1*3 r2 r4 \section
  \tag #'dash    {<<{\vt ees'8 8} \new Voice {\vo ees4}>>}
  \tag #'v1      {                                ees4   }
  \tag #'(v2 v3) {       ees'8 8                         }
}

melodyB = \relative {
  \tag #'dash    {<<{\vo d'8 \ov ees f4 ees d} \new Voice {\vt d4 \vo f ees d}>>|}
  \tag #'(v1 v3) {       d8      ees f4 ees d                                   |}
  \tag #'v2      {                                             d4     f ees d   |}
  c2. ees4 |
  \tag #'dash {<<{\vt \teeny d8 ees \normalsize \vo f4 ees8 ees \vo d4}
                 \new Voice {\vo d4 \vo f ees8 8 d4}>>}|
  \tag #'v1   {d4 f ees8 8 d4 |}
  \tag #'v2   {d8 ees f4 ees d |}
  \tag #'v3   {d4 f ees d |}
  \tag #'dash    {<<{c2. \vo g'8 8} \new Voice {\vt s2. r4}>>|} % 1c
  \tag #'v1      { c2. g'8 8 |}
  \tag #'(v2 v3) { c,2. r4 |}
  \tag #'dash {<<{\vt \teeny c8 b c4 \normalsize \ov aes4 \vt \teeny aes8 bes \normalsize}
                 \new Voice {\normalsize \vo c2 s4 aes}>> |}
  \tag #'v1 {c2 aes4 4|}
  \tag #'v2 {c8 b c4 aes4 8 bes|}
  \tag #'v3 {c8 b c4 aes4 4|}
  \tag #'dash {<<{\vo aes8 bes c4 bes aes} \new Voice {\vt \teeny c4 s2.}>> \ov |}
  \tag #'(v1 v3) {aes8 bes c4 bes aes |}
  \tag #'v2      {c4 c bes aes |}
  g1 | R | ees'4. 8 c2~ | 1 | % 2a
  bes4. 8 g2~ | 1 | aes2 f~ | 2. g4 |
  c,4 r r2 | R1 | R | r2 r4 ees8 8 |
}

melodyC = \relative {
  d'4 f ees d | % 3a
  \tag #'dash    {<<{c2. \vo ees8 8 \ov} \new Voice {\vt s2. ees4}>>|}
  \tag #'v4      {c2. ees8 8|}
  \tag #'(v5 v6) {c2. ees4|}
  d4 f ees d |
  \tag #'dash    {<<{c2. \vt \teeny g'8 8 \normalsize \ov} \new Voice {\ov s2. \vo r4}>>|} % 3b
  \tag #'(v4 v6) {c,2. r4 |}
  \tag #'v5      {c2. g'8 8|}
  \tag #'dash    {<<{\vo c8 b \ov c4 aes bes} \new Voice {\vt c4 s2.}>>|}
  \tag #'(v4 v6) {c8 b c4 aes bes|}
  \tag #'v5      {c4 4 aes bes|}
  \tag #'dash    {<<{c4 \vt \teeny c8 8~8 bes \ov \normalsize aes4} \new Voice {\vo s4 c bes s}>>|}
  \tag #'(v4 v6) {c4 4 bes aes|}
  \tag #'v5      {c4 8 8~8 bes aes4|}
  g1 | % 3c
  \tag #'dash    {<<{r4 \vo \override NoteHead.style = #'cross fis8 g a b c d \revert NoteHead.style |}
                    \new Voice {\vt R1}>>|}
  \tag #'v4      {r4 \override NoteHead.style = #'cross fis,8 g a b c d \revert NoteHead.style |}
  \tag #'(v5 v6) { R1 |}
  ees4. 8 c2~ |
  \tag #'dash    {<<{\vt \teeny c4 \vo \override NoteHead.style = #'cross ees,8 8 8 f g aes \revert NoteHead.style \normalsize} \new Voice {c1}>>|}
  \tag #'v4      {c4 \override NoteHead.style = #'cross ees,8 8 8 f g aes \revert NoteHead.style |}
  \tag #'(v5 v6) {c1 |}
  bes4. 8 g2~ | % 4a
  \tag #'dash    {<<{\vt \teeny g4 \override NoteHead.style = #'cross \vo ees8 8 8 8 f g \ov \normalsize \revert NoteHead.style} \new Voice {\vo g1}>>|}
  \tag #'v4      {g4 \override NoteHead.style = #'cross ees8 8 8 8 f g \revert NoteHead.style |}
  \tag #'(v5 v6) { g1 |}
  aes2 f~ | 2. g4 |
  c,4 r r2 | R1 | R | r2 r4 % 4b
  \tag #'dash {<<{\vo ees8 8 \ov} \new Voice {\vt ees4}>>|}
  \tag #'(v4 v5) {ees8 8 |}
  \tag #'v6      {ees4 |}
}

melodyD = \relative {
  d'8 ees f4 ees8 8 d4 | c2. ees4 | d8 ees f4 ees d | % 4c
  c2. g'4 | c4. 8 aes4 \breathe aes | 8 bes c4 bes aes | % 5a
  g1~ | 2. 4 | ees'8 d ees4 c2~ | 2. 4 |
  bes8 a bes4 g2~ | 2. bes4 | 2 b | c d |
  ees1~ | 1 | r4 \override NoteHead.style = #'cross ees4 4 r | R1 |
}

melody = {
  \keepWithTag #'dash \melodyA
  \repeat volta 3 { \keepWithTag #'dash \melodyB }
  \repeat volta 3 { \keepWithTag #'dash \melodyC }
  \melodyD
}

melodySingle = {
  \keepWithTag #'v1 \melodyA
  \keepWithTag #'v1 \melodyB
  \keepWithTag #'v2 \melodyB
  \keepWithTag #'v3 \melodyB
  \keepWithTag #'v4 \melodyC
  \keepWithTag #'v5 \melodyC
  \keepWithTag #'v6 \melodyC
  \melodyD
}

dynamicsMelody = {
  \override DynamicTextSpanner.style = #'none
}

wordsOne = \lyricmode {
  \stanza "1."
  You’re _ wear -- ing you’re squeak -- y shoes,
  And right _ there tak -- ing a snooze
  Is a ti _ _ -- ger, so _ how do you walk on by?
  \stanza \markup\normal-weight\italic "(loud whisper)" Si -- lent -- ly, __ si -- lent -- ly, __
  Si -- lent -- L. Y.
  \stanza "2." You’re a
}

wordsTwo = \lyricmode {
  \stanza "2."
  "(You’re" "a)" sec -- _ ret a -- gent man
  Who’s af -- ter the sec _ -- ret plan.
  _ _ How do you act so they don’t _ know you’re a spy?
  \stanza \markup\normal-weight\italic "(acting suspiciously)" Nor -- mal -- ly, __ nor -- mal -- ly, __
  Nor -- mal -- L. Y.
  \stanza "3." At an
}

wordsThree = \lyricmode {
  \stanza "2."
  "(At" "an)" eat -- ing con -- test you boast
  That you _ can eat _ the most.
  _ _ How do you down your _ fif -- ti -- eth piece of pie?
  \stanza \markup\normal-weight\italic "(nauseated)"
  Ea -- ger -- ly, __ ea -- ger -- ly, __
  Ea -- ger -- L. Y.
  \stanza "4." On the
}

wordsFour = \lyricmode {
  \stanza "4."
  lake your boat up -- set,
  And your clothes got soak -- ing wet.
  _ _ How do you stand and wait for \nom _ them _ \yesm to dry?
  \stanza \markup\normal-weight\italic "(shivering)"
  D -- d -- d -- d -- d -- d -- pa -- tient -- ly, __
  D -- d -- d -- d -- d -- d -- pa -- tient -- ly, __
  D -- d -- d -- d -- d -- d -- pa -- tient -- L. Y.
  \stanza "5." In the
}

wordsFive = \lyricmode {
  \stanza "5."
  pub -- lic li -- bra -- ry
  You _ fall and hurt your knee.
  But the sign _ says QUI -- ET PLEASE, so how can you cry?
  \stanza \markup\normal-weight\italic "(crying)"
  "" _ _ _ _ _ Qui -- et -- ly, __
  "" _ _ _ _ _ qui -- et -- ly, __
  "" _ _ _ _ _ Qui -- et -- L. Y.
  \stanza "6." As you
}

wordsSix = \lyricmode {
  \stanza "6."
  walk a -- long the street
  A _ por -- cu -- pine you meet.
  _ _ How do you shake his hand when \nom _ he _ says \yesm “hi”?
  \stanza \markup\normal-weight\italic "(warily)"
  "" _ _ _ _ _ Care -- fu -- ly, __
  "" _ _ _ _ _ care -- fu -- ly, __
  "" _ _ _ _ _ Care -- fu -- L. Y.
  \stanza "7." You _
}

wordsSeven = \lyricmode {
  \stanza "7."
  en -- ter a ver -- y dark room,
  And sit -- ting there in the gloom
  Is Drac -- u -- la,
  Now how do you say good -- bye? __
  Im -- me -- di -- ate -- ly, __
  im -- me -- di -- ate -- ly, __
  Im -- me -- di -- ate -- L. Y. __
  \stanza \markup\normal-weight\italic "(Spoken)"
  Bye bye!
}

wordsSingle = \lyricmode {
  \stanza "1."
  You’re wear -- ing you’re squeak -- y shoes,
  And right here tak -- ing a snooze
  Is a ti -- ger, so how do you walk on by?
  \stanza \markup\normal-weight\italic "(loud whisper)" Si -- lent -- ly, __ si -- lent -- ly, __
  Si -- lent -- L. Y.

  \stanza "2."
  You’re a sec -- ret a -- gent man
  Who’s af -- ter the sec -- ret plan.
  How do you act so they don’t know you’re a spy?
  \stanza \markup\normal-weight\italic "(acting suspiciously)" Nor -- mal -- ly, __ nor -- mal -- ly, __
  Nor -- mal -- L. Y.

  \stanza "3."
  At an eat -- ing con -- test you boast
  That you can eat the most.
  How do you down your fif -- ti -- eth piece of pie?
  \stanza \markup\normal-weight\italic "(nauseated)"
  Ea -- ger -- ly, __ ea -- ger -- ly, __
  Ea -- ger -- L. Y.
  
  \stanza "4."
  On the lake your boat up -- set,
  And your clothes got soak -- ing wet.
  How do you stand and wait for them to dry?
  \stanza \markup\normal-weight\italic "(shivering)"
  D -- d -- d -- d -- d -- d -- pa -- tient -- ly, __
  D -- d -- d -- d -- d -- d -- pa -- tient -- ly, __
  D -- d -- d -- d -- d -- d -- pa -- tient -- L. Y.
  
  \stanza "5."
  In the pub -- lic li -- bra -- ry
  You fall and hurt your knee.
  But the sign says QUI -- ET PLEASE, so how can you cry?
  \stanza \markup\normal-weight\italic "(crying)"
  Qui -- et -- ly, __
  qui -- et -- ly, __
  Qui -- et -- L. Y.
  
  \stanza "6."
  As you walk a -- long the street
  A por -- cu -- pine you meet.
  How do you shake his hand when he says “hi”?
  \stanza \markup\normal-weight\italic "(warily)"
  Care -- fu -- ly, __
  care -- fu -- ly, __
  Care -- fu -- L. Y.
  
  \stanza "7."
  You en -- ter a ver -- y dark room,
  And sit -- ting there in the gloom
  Is Drac -- u -- la,
  Now how do you say good -- bye? __
  Im -- me -- di -- ate -- ly, __
  im -- me -- di -- ate -- ly, __
  Im -- me -- di -- ate -- L. Y. __
  \stanza \markup\normal-weight\italic "(Spoken)"
  Bye bye!
}

midiWords = \lyricmode {
  \stanza "1."
  "You’re " wear "ing " "you’re " squeak "y " "shoes, "
  "\nAnd " "right " "here " tak "ing " "a " "snooze "
  "\nIs " "a " ti "ger, " "so " "how " "do " "you " "walk " "on " "by? "
  "\n(loud whisper) Si" lent "ly, " si lent "ly, "
  "\nSi" lent "L. " "Y.\n"

  \stanza "2."
  "\nYou’re " "a " sec "ret " a "gent " "man "
  "\nWho’s " af "ter " "the " sec "ret " "plan. "
  "\nHow " "do " "you " "act " "so " "they " "don’t " "know " "you’re " "a " "spy? "
  "\n(acting suspiciously) Nor" mal "ly, " nor mal "ly, "
  "\nNor" mal "L. " "Y.\n"

  \stanza "3."
  "\nAt " "an " eat "ing " con "test " "you " "boast "
  "\nThat " "you " "can " "eat " "the " "most. "
  "\nHow " "do " "you " "down " "your " fif ti "eth " "piece " "of " "pie? "
  "\n(nauseated) Ea" ger "ly, "  ea ger "ly, " 
  "\nEa" ger "L. " "Y.\n"
  
  \stanza "4."
  "\nOn " "the " "lake " "your " "boat " up "set, "
  "\nAnd " "your " "clothes " "got " soak "ing " "wet. "
  "\nHow " "do " "you " "stand " "and " "wait " "for " "them " "to " "dry? "
  "\n (shivering) D" d d d d d pa tient "ly, " 
  "\nD" d d d d d pa tient "ly, " 
  "\nD" d d d d d pa tient "L. " "Y.\n"
  
  \stanza "5."
  "\nIn " "the " pub "lic " li bra "ry "
  "\nYou " "fall " "and " "hurt " "your " "knee. "
  "\nBut " "the " "sign " "says " QUI "ET " "PLEASE, " "so " "how " "can " "you " "cry? "
  "\n(crying) Qui" et "ly, " 
  "\nqui" et "ly, " 
  "\nQui" et "L. " "Y.\n"
  
  \stanza "6."
  "\nAs " "you " "walk " a "long " "the " "street "
  "\nA " por cu "pine " "you " "meet. "
  "\nHow " "do " "you " "shake " "his " "hand " "when " "he " "says " "“hi”? "
  "\n(warily) Care" fu "ly, " 
  "\ncare" fu "ly, " 
  "\nCare" fu "L. " "Y. "
  
  \stanza "7."
  "\nYou " en "ter " "a " ver "y " "dark " "room, "
  "\nAnd " sit "ting " "there " "in " "the " "gloom "
  "\nIs " Drac u "la, "
  "\nNow " "how " "do " "you " "say " good "bye? " 
  "\nIm" me di ate "ly, " 
  "\nim" me di ate "ly, " 
  "\nIm" me di ate "L. " "Y. " 
  "\n(Spoken) Bye " "bye! "
}

pianoRHone = \relative {
  \global
  r4 <ees' g c>2 <ees g>4 | \vo f8 g aes4 g ees | c1 | r2 r4 \section
  ees4 |
  \repeat volta 3 {
    d8 ees f4 ees d | c2. ees4 | d f ees8 8 d4 |
    c2. g'8 8 | c2 aes4 4 | 8 bes c4 bes aes |
    g1 | \ov r4 <f b>8 8~8 c' <f, b d>4 | \vo e'4. 8 c2 | \ov <c' ees>4. 8 <aes c>2 | % 3a
    \vo bes,4. 8 g2 | \ov <ees' bes'>4. 8 <bes g'>2 | \vo aes2 f~ | 2. g4 |
    r4 <ees g c>2 <ees g>4 | f8 g aes4 g ees | c1 | r2 r4 ees8 8 |
  }
  \repeat volta 3 {
    d4 f ees d | c2. ees8 8 | d4 f e d | % 3a
    c2. g'8 8 | c b c4 aes bes | c c bes aes |
    g1 | \ov r4 fis8 g \vo a b c d | ees4. 8 c2 | \ov <c' ees>4. 8 <aes c>2 |
    \vo bes,4. 8 g2 | \ov<ees' bes'>4. 8 <bes g'>2 | \vo aes2 f~ | 2.(g4) | % 4a
    r4 <ees g c>2 <ees g>4 | f8 g aes4 g ees | c1 | r2 r4 ees8 8 |
  }
  d8 ees f4 ees8 8 d4 | \ov <ees, g c>2. <g c ees>4 | \vo d'8 ees d4 ees d |
  \ov <ees, g c>2. <ees' g>4 \vo <aes c>4. c8 aes4 \breathe aes | 8 bes c4 bes aes | % 5a
  g1~ | 2. 4 | ees'8 d ees4 c2~ | 2. 4 |
  bes8 a bes4 g2~ | 2. bes4 | 2 b | c d |
  \ov ees4 <ees, g bes ees>2-> <ees g bes>4 | \vo aes8 bes c4 bes g | \ov <g, bes ees>4-. r r <d' aes' bes>4-.-> | <ees g bes ees>-.-> r r2 |
}

pianoRHtwo = \relative {
  \global \vt
  s1 | des'2 r4 b | r <d, ees g>8-. q-. r4 q-. | r4 q8-. q-. r4 \section
  <g c>4 |
  \repeat volta 3 {
    r4 <aes c> r <f b> | r <ees g> r <g c> | r <aes c> r <g b> |
    r4 <ees g> r <c' ees> | r <c ees aes> r <c ees> | r <ees aes> r <c ees> |
    r4 <bes ees> r q | s1 | r4 <ees aes c> r <ees aes> | s1 | % 2a
    r4 <bes ees g> r <bes ees> | s1 | r4 <c f> r <aes c> | r <b d> r <b f'> |
    c1 | des2 r4 b | r <d, ees g>8-. q-. r4 q-. | r q8-. q-. r4 <g c>4 |
  }
  \repeat volta 3 {
    r4 <aes c> r <f b> | r <ees g> r <g c> | r <aes c> r <f b> | % 3a
    r4 <ees g> r <c' ees> | r <ees aes> r q | r q r <c ees> |
    r4 <bes ees> r q | s2 f' | r4 <ees aes c> r <ees aes> | s1 |
    r4 <bes ees g> r <bes ees> | s1 | r4 <c f> r <aes c> | r <b d> r <b f'> | % 4a
    c1 | des2 r4 b | r <d, ees g>8-. q-. r4 q-. | r4 q8-. q-. r4 <g c> |
  }
  <aes c>2 <f b> | s1 | <aes c>2 <f b> |
  s1 | <c' ees> | q | % 5a
  <bes ees>1 | <b f'>2. r4 | r <aes' c> r <ees aes> | r q r q |
  r4 <ees g> r <bes ees> | r q r <ees g> | r <d aes'> r q | r q r <d bes'> |
  s1 | r4 <ees aes> r <bes d> | s1*2 |
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
}

pianoLHone = \relative {
  \global
  c,4 r g' r | des r g r | c, r g' r | c, r g' \section
  r4 |
  \repeat volta 3 {
    f4 r g r | c, r g' r | f r g r |
    c,4 r g' r | aes r ees' r | c r aes r |
    ees4 r bes' r | d r g r | aes r ees r | aes r ees aes | % 2a
    g4 r ees r | g r ees g | f r d r | g, r d' r |
    c4 r g r | des r g r | c, r g' r | c, r g' r |
  }
  \repeat volta 3 {
    f4 r g r | c, r g' r | f r g r | % 3a
    c, r g' r | aes r ees r | aes r aes r |
    ees r bes' r | d g g, g' | aes r ees r | aes r ees aes |
    g4 r ees r | g r ees g | f r d r | g, r d' r | % 4a
    c4 r g r | des r g r | c, r g' r | c, r g' r |
  }
  f2 g | c c, | f g |
  c2 c, | aes'1 | 1 | % 5a
  ees2 bes' | d g | aes4 r ees r | aes r ees r |
  g4 r ees r | g r ees r | f r bes, r | f r bes r |
  ees,4 r bes' r | aes r bes r | ees,-. r r bes'-.-> | ees,-.-> r <ees, ees'>-.-> r |
}

pianoLHtwo = \relative {
  \global \vt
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
%        \new FretBoards { \ChordTrack }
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
            \addlyrics {\wordsOne \wordsFour \wordsSeven}
            \addlyrics {\wordsTwo \wordsFive}
            \addlyrics {\wordsThree \wordsSix}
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
%        \new FretBoards \ChordTrack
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
            \new Voice \melodySingle
            \addlyrics \wordsSingle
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
            \new Voice \melodySingle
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
