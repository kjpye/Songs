\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "swing.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "All Shook Up"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Otis Blackwell & Elvis Presley"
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
  \key bes \major
  \time 2/2
}

TempoTrack = {
  \global
  \tempo "Medium Shuffle Rhythm" 4=120
  \set Score.tempoHideNote = ##t
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \textMark \markup\box "13a" s1*3 | s2 s8
  \textMark \markup\box "13b" s4. s1*3
  \textMark \markup\box "13c" s1*4
  \textMark \markup\box "13d" s1*5
  \textMark \markup\box "14a" s1*3
  \textMark \markup\box "14b" s1*4
  \textMark \markup\box "14c" s1*5
  \repeat volta 2 {
    \textMark \markup\box "14d" s1*4
    \textMark \markup\box "14e" s1*4
    \textMark \markup\box "15a" s1*3
    \textMark \markup\box "15b" s1*4
    \textMark \markup\box "15c" s1*3
    \alternative {
      { s1*2 }
      {
        \textMark \markup\box "15d" s1*5
        \textMark \markup\box "15e" s1*5
      }
    }
  }
}

ChordTrack = \chordmode {
  s1*3 | s2 s8
  s4. | bes1 | s1*2 |
  bes1 | s1*3 |
  bes1 | ees:7 | f:7 | bes2 ees:7 | bes1 |
  bes1 | s1*2 | % 14a
  bes1 | s1*3 |
  bes1 | ees:7 | f:7 | bes2 ees:7 | bes1 |
  \repeat volta 2 {
    ees1:7 | s | bes | s |
    ees1:7 | s | f:7 | s |
    bes1 | s | s | % 15a
    bes1 | s | s | s |
    bes1 | ees:7 | f:7 |
    \alternative {
      { bes2 ees:7 | bes1 | }
      {
        bes1 | s | ees:7 | f:7 | bes |
        s1 | ees:7 | f:7 | bes | s |
      }
    }
  }
}

melodyA = \relative {
  r1*3 | s2 s8 \section \break
  f'8 g f \section | bes4 4 8(f) g4 | d' cis8 d~4. f,8 | bes8 8 8 8 8(f) g f |
  d'4 cis8 d~4. f,8 | bes4 8 8 4 f | d'8 8 cis d~d f, g4 | bes4 r r r8 f |
  d'4 cis8 d~d f,(g4) | bes2 r8 c4. | 2. bes8(g) bes1~ | 2. r8 f |
  bes4 4 8 f g f | d'4 cis8 d~4. f,8 | bes4 8 8 8(f) g f | % 14a
  d'4 cis8 d~4 r | bes4 8 8 4 g8 f | d'4 cis8 d~d f, g4 | bes r r r8 f |
  d'4 cis8 d~d f,(g4) | bes2 r8 c4. | 2. bes8(g) bes1~ | 4 r r2 |
}

melodyB = \relative {
  \tag #'dash {c''4 bes c \slurDashed bes8(c) \slurSolid |} % 14d
  \tag #'v1   {c4   bes c             bes8(c)            |}
  \tag #'v2   {c4   bes c             bes8 c             |}
  \tag #'dash {des4 bes8 c~4 \slurDashed bes8(bes) \slurSolid |}
  \tag #'v2   {des4 bes8 c~4             bes4                 |}
  \tag #'v1   {des4 bes8 c~4             bes8 bes             |}
  \tag #'dash {\slurDashed d8(d) \slurSolid cis4 d bes8 8 |}
  \tag #'v2   {            d4               cis4 d bes8 8 |}
  \tag #'v1   {            d8 d             cis4 d bes8 8 |}
  \tag #'dash {d4 <<{\tiny \vt cis8 8 d4} \new Voice {\vo \normalsize cis8 d~4}>> \normalsize \ov \slurDashed bes8(8) \slurSolid |}
  \tag #'v1   {d4 cis8 d~4 bes8 8 |}
  \tag #'v2   {d4 cis8 8 d4 bes4 |}
  \tag #'dash {\slurDashed c8(8) bes4 c bes8(8) \slurSolid |} % 14e
  \tag #'v1   {            c4    bes4 c bes                |}
  \tag #'v2   {            c8 8  bes4 c bes8 8             |}
  \tag #'dash {c4 bes4 c \slurDashed bes8(8) \slurSolid |}
  \tag #'v1   {c4 bes4 c             bes4               |}
  \tag #'v2   {c4 bes4 c             bes8 8             |}
  \tag #'dash {
  c4 c c
  <<
    { \vt \slurDashed f,8(8) \slurSolid | g4 \slurDashed g8(f) \slurSolid g4 f | }
    \new Voice { \vo \tiny f'8^\markup\italic Opt. f | g(f) g(f) g(f) g(f) | }
  >> \normalsize \ov }
  \tag #'v1 {c4 c c <<{\vt f, | g4 8 f g4 f |} \new Voice {\vo \tiny f'4^\markup\italic Opt. | g8(f) g(f) g(f) g(f) |}>> \normalsize \ov}
  \tag #'v2 {c4 c c <<{\vt f,8 8 | g4 8(f) g4 f |} \new Voice {\vo \tiny f'4^\markup\italic Opt. | g8(f) g(f) g(f) g(f) |}>> \normalsize \ov}
  bes,4 4 4 g8 f | d'4 cis8 d~4. f,8 | bes8 8 4 8(f) g f | % 15a
  d'8 8 cis d~4. f,8 | bes4 4 4 g8 f | d'4 cis8 d~d f, g4 | bes4 r r r8 f |
  d'4 cis8 d~d f,(g4) | bes2 r8 c4. | c2. bes8(g) |
}

melodyC = \relative { bes'1~ | 2. r8 bes | }
melodyD = \relative {
  bes'2. cis4 | d cis8 d~d f,(g4) | bes2 r8 c4. | 2. bes8(g) | bes2. cis4 |
  d4 cis8 d~d f,(g4) | bes2 r8 c4. | 2. bes8(g) | bes2. cis4 | d cis8 d~2 |
}

melody = {
  \global
  \melodyA
  \repeat volta 2 {
    \keepWithTag #'dash \melodyB
    \alternative { \melodyC \melodyD }
  }
  \bar "|."
}

melodySingle = {
  \global
  \melodyA
  \keepWithTag #'v1 \melodyB \melodyC
  \keepWithTag #'v2 \melodyB \melodyD
  \bar "|."
}

dynamicsMelody = {
  \override DynamicTextSpanner.style = #'none
  s1*28
  \repeat volta 2 {
    s1*6 | s2\< s\! | s1*11 |
    \alternative {
      { s1*2 }
      { s1*10 }
    }
  }
}

wordsOne = \lyricmode {
  A -- well -- a, bless my soul, __
  What’s wrong with me? __
  I’m itch -- ing like a man __ on a fuz -- zy tree __
  My friends say I’m act -- in’ queer as a bug __
  I’m in love
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  My hands are sha -- ky and my knees are weak. __
  I can’t seem to stand __ on my own two feet, __
  Who do you thank when you have such luck? __
  I’m in love!
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __

  \stanza "1."
  Please don’t ask what’s on my mind, __
  \nom I’m a lit -- tle \yesm mixed up but I’m feel -- in’ fine __ \skip 1
  \nom When I’m \yesm near __ that girl that __ I __ love best,
  My __ heart beats so it scares __ \nom me to \yesm death!

  She touched my hand,
  What a chill I got, __
  Her kiss -- es are like __ a vol -- ca -- no that’s hot! __
  I’m proud to say she’s my but -- ter cup, __
  I’m in love!
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  
  \stanza "2." My

  yeah!
  I’m All Shook Up! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  I’m All Shook Up! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  I’m All Shook Up! __
}

wordsTwo = \lyricmode {
  \repeat unfold 86 \skip 1
  \stanza "2."
  Tongue gets tied \nom when I \yesm try to speak, __
  My __ in -- sides shake like a leaf on \nom a tree, __ \yesm
  There’s __ \nom on -- ly \yesm one cure \nom for this \yesm soul __ of mine,
  \nom That’s to \yesm have the girl \nom that I \yesm love __ so __ fine!
}

wordsSingle = \lyricmode {
  A -- well -- a, bless my soul, __
  What’s wrong with me? __
  I’m itch -- ing like a man __ on a fuz -- zy tree __
  My friends say I’m act -- in’ queer as a bug __
  I’m in love
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  My hands are sha -- ky and my knees are weak. __
  I can’t seem to stand __ on my own two feet, __
  Who do you thank when you have such luck? __
  I’m in love!
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __

  \stanza "1."
  Please don’t ask what’s on my mind, __
  I’m a lit -- tle mixed up but I’m feel -- in’ fine __
  When I’m near __ that girl that __ I __ love best,
  My __ heart beats so it scares __ me to death!

  She touched my hand,
  What a chill I got, __
  Her kiss -- es are like __ a vol -- ca -- no that’s hot! __
  I’m proud to say she’s my but -- ter cup, __
  I’m in love!
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  
  \stanza "2."
  My Tongue gets tied when I try to speak, __
  My __ in -- sides shake like a leaf on a tree, __ 
  There’s __ on -- ly one cure for this soul __ of mine,
  That’s to have the girl that I love __ so __ fine!
  She touched my hand,
  What a chill I got, __
  Her kiss -- es are like __ a vol -- ca -- no that’s hot! __
  I’m proud to say she’s my but -- ter cup, __
  I’m in love!
  I’m ALL SHOOK UP! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  
  I’m All Shook Up! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  I’m All Shook Up! __
  Mm __ mm oh, oh, yeah, __ yeah! __
  I’m All Shook Up! __
}

wordsMidi = \lyricmode {
  "A-" "well-" "a, " "bless " "my " "soul, " 
  "\nWhat’s " "wrong " "with " "me? " 
  "\nI’m " itch "ing " "like " "a " "man "  "on " "a " fuz "zy " "tree " 
  "\nMy " "friends " "say " "I’m " act "in’ " "queer " "as " "a " "bug " 
  "\nI’m " "in " "love "
  "\nI’m " "ALL " "SHOOK " "UP! " 
  "\nMm "  "mm " "oh, " "oh, " "yeah, "  "yeah! " 
  "\nMy " "hands " "are " sha "ky " "and " "my " "knees " "are " "weak. " 
  "\nI " "can’t " "seem " "to " "stand "  "on " "my " "own " "two " "feet, " 
  "\nWho " "do " "you " "thank " "when " "you " "have " "such " "luck? " 
  "\nI’m " "in " "love! "
  "\nI’m " "ALL " "SHOOK " "UP! " 
  "\nMm "  "mm " "oh, " "oh, " "yeah, "  "yeah! " 

  \stanza "1."
  "\nPlease " "don’t " "ask " "what’s " "on " "my " "mind, " 
  "\nI’m " "a " lit "tle " "mixed " "up " "but " "I’m " feel "in’ " "fine " 
  "\nWhen " "I’m " "near "  "that " "girl " "that "  "I "  "love " "best, "
  "\nMy "  "heart " "beats " "so " "it " "scares "  "me " "to " "death! "

  "\nShe " "touched " "my " "hand, "
  "\nWhat " "a " "chill " "I " "got, " 
  "\nHer " kiss "es " "are " "like "  "a " vol ca "no " "that’s " "hot! " 
  "\nI’m " "proud " "to " "say " "she’s " "my " but "ter " "cup, " 
  "\nI’m " "in " "love! "
  "\nI’m " "ALL " "SHOOK " "UP! " 
  "\nMm "  "mm " "oh, " "oh, " "yeah, "  "yeah! " 
  
  \stanza "2."
  "\nMy " "Tongue " "gets " "tied " "when " "I " "try " "to " "speak, " 
  "\nMy "  in "sides " "shake " "like " "a " "leaf " "on " "a " "tree, "  
  "\nThere’s "  on "ly " "one " "cure " "for " "this " "soul "  "of " "mine, "
  "\nThat’s " "to " "have " "the " "girl " "that " "I " "love "  "so "  "fine! "
  "\nShe " "touched " "my " "hand, "
  "\nWhat " "a " "chill " "I " "got, " 
  "\nHer " kiss "es " "are " "like "  "a " vol ca "no " "that’s " "hot! " 
  "\nI’m " "proud " "to " "say " "she’s " "my " but "ter " "cup, " 
  "\nI’m " "in " "love! "
  "\nI’m " "ALL " "SHOOK " "UP! " 
  "\nMm "  "mm " "oh, " "oh, " "yeah, "  "yeah! " 
  
  "\nI’m " "All " "Shook " "Up! " 
  "\nMm "  "mm " "oh, " "oh, " "yeah, "  "yeah! " 
  "\nI’m " "All " "Shook " "Up! " 
  "\nMm "  "mm " "oh, " "oh, " "yeah, "  "yeah! " 
  "\nI’m " "All " "Shook " "Up! " 
}

pianoRHone = \relative {
  \global
  r8 <f' bes d> <e a cis>4 <f bes d> <e a cis> |
  <f bes d>4 <e a cis>8 <f bes d>~4 r |
  r8 q8 <e a cis>4 <f bes d> <e a cis>8 <f bes d>~ |
  q2 r8 \section
  f8 g f \section | % 13b
  <d f g bes>4 4 8 f g4 |
  <f bes d>4 <e a cis>8 <f bes d>~4. f8 |
  <d f g bes>8 bes' q bes q f g f |
  <f bes d>4 <e a cis>8<f b d>~4. f8 | % 13c
  <d f g bes>4 8 bes' q4 f |
  <f bes d>8 8 <e a cis> <f bes d>~8 f g4 |
  <d f g bes>4 r r r8 f |
  <f bes d>4 <e a cis>8 <f bes d>~8 f g4 | % 13d
  <des f g bes>2 r8 q4. |
  <ees g a bes>2. \vo bes'8 g |
  <f g bes>1~ |
  q2. \ov r8 f |
  <d f g bes>4 4 8 f g f | % 14a
  <f bes d>4 <e a cis>8 <f bes d>~4. f8 |
  <d f g bes>4 8 bes' q(f) g f |
  <f bes d>4 <e a cis>8 <f bes d>~4 r | % 14b
  <d f g bes>4 8 bes' q4 g8 f |
  <f bes d>4 <e a cis>8 <f bes d>~8 f g4 |
  <d f g bes> r4 r r8 f |
  <f bes d>4 <e a cis>8 <f bes d>~8 f g4 | % 14c
  <des f g bes>2 r8 q4. |
  <ees g a c>2. \vo bes'8 g |
  <f g bes>1~ |
  q1 |
  \repeat volta 2 {
    c'4 bes c bes8 c | % 14d
    des4 bes8 c~4 bes4 \ov |
    <f bes d>8 bes <e, a cis>4 <f bes d> <d f g bes>8 bes' |
    <f bes d>4 <e a cis> <f bes d> bes |
    \vo c4 bes c bes | % 14e
    c4 bes c bes \ov |
    <ees, g a c>4-> r r2 |
    q4-> r r2 |
    <d f g bes>4 4 4 g8 f | % 15a
    <f bes d>4 <e a cis>8 <f bes d>~4. f8 |
    <d f g bes>8 bes' q4 q8~f8 g f |
    <f bes d>8 d' <e, a cis> <f bes d>~4. f8 | % 15b
    <d f g bes>4 4 4 g8 f |
    <f bes d>4 <e a cis>8 <f bes d>~8 f g4 |
    <d f g bes>4 r r r8 f |
    <f bes d>4 <e a cis>8 <f bes d>~8 f g4 | % 15c
    <des f g bes>2 r8 q4. |
    <ees g a c>2. \vo bes'8 g |
    \alternative {
      { <f g bes>1~ | 2. r8 bes | }
      {
        <d, f g bes>2. <e a cis>4 | % 15d
        <f bes d>4 <e a cis>8 <f bes d>~8 f g4 |
        <des f g bes>2 r8 q4. |
        <ees g a c>2. \vo bes'8 g \ov |
        <d f g bes>2. <e a cis>4 |
        <f bes d>4 <e a cis>8 <f bes d>~8 f g4 | % 15e
        <des f g bes>2 r8 q4. |
        <ees g a c>2. \vo bes'8 g \ov |
        <d f g bes>2. <e a cis>4-> |
        <f bes d>4-> <e a cis>8-> <f bes d>-> ~ 2 |
      }
    }
  }
  \bar "|."
}

pianoRHtwo = \relative {
  \global
  \voiceTwo
  s1*11 |
  s1*2 | s2. <c' ees>4 | d2(des | d2.) s4 |
  s1*9 | s2. <c ees>4 | d2(des | d1) | % 14abc
  \repeat volta 2 {
    <des f g>1 | q1 | s1*2 | % 14d
    <des f g>1 | q1 | s1*2 |
    s1*9 | s2. <c ees>4 |
    \alternative {
      { d2(des | d2.) r4 | }
      { s1*3 | s2. q4 | s1*3 | s2. q4 | s1*2 | }
    }
  }
  \bar "|."
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s1\f
}

pianoLHone = \relative {
  \global
  bes,,4 d f g | bes g f d | bes d f g | bes f8 bes,~8 \section
  r8 r4 \section |
  bes4 d f g | bes g f d | bes d f g |
  bes4 g f d | bes d f g | bes g f d | bes d f g |
  bes4 g f d | ees g bes ees, | f a c f, | bes, d ees g | bes g f d |
  bes4 d f g | bes g f d | bes d f g | % 14a
  bes4 g f d | bes d f g | bes g f d | bes d f g |
  bes4 g f d | ees g bes ees, | f a c f, | bes, d ees g | bes g f d |
  \repeat volta 2 {
    ees4 g bes g | ees bes' g ees | bes d f d | bes f' d bes |
    ees4 g bes g | ees bes' g ees | f-> r r2 | f4-> r r2 |
    bes,4 d f g | bes g f d | bes d f g | % 15a
    bes4 g f d | bes d f g | bes g f d | bes d f g |
    bes4 g f d | ees g bes ees, | f a c f, |
    \alternative {
      { bes,4 d ees g | bes g f d | }
      {
        bes4 d f g | bes g f d | ees g bes ees, | f a c f, | bes, d f g |
        bes4 g f d | ees g bes ees, | f a c f, | bes, d f g | bes-> f8-> bes-> ~4 bes,-^ |
      }
    }
  }
  \bar "|."
}

pianoLHtwo = \relative {
  \global
  \voiceTwo

  \repeat volta 2 {
    \alternative {
      {}
      {}
    }
  }
  \bar "|."
}

#(set-global-staff-size 19)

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
          \new Dynamics \TempoTrack
          \new Dynamics \dynamicsMelody
          \new Staff \with {
%            \consists "Volta_engraver"
          }
          <<
            \new Voice \RehearsalTrack
            \new Voice = "melody" \melody
            \new Lyrics \lyricsto "melody" \wordsOne
            \new Lyrics \lyricsto "melody" \wordsTwo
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
          \new Dynamics \TempoTrack
          \new Dynamics \dynamicsMelody
          \new Staff \with {
          }
          <<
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
        \new ChordNames \ChordTrack
%        \new FretBoards \ChordTrack
      >>
      <<
        \new ChoirStaff
        <<
          \new Dynamics \TempoTrack
          \new Dynamics \dynamicsMelody
          \new Staff \with {
          }
          <<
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
          \new Dynamics \TempoTrack
          \new Dynamics \dynamicsMelody
          \new Staff \with {
            midiInstrument = "choir aahs"
          }
          <<
            \new Voice \tripletFeel 8 \melodySingle
            \addlyrics \wordsMidi
          >>
        >>
        \new PianoStaff
        <<
          \new Staff = piano \with {
            midiInstrument = "acoustic grand piano"
          }
          <<
            \new Voice \tripletFeel 8 \pianoRHone
            \new Voice \tripletFeel 8 \pianoRHtwo
            \new Dynamics \dynamicsPiano
            \new Voice \tripletFeel 8 \pianoLHone
            \new Voice \tripletFeel 8 \pianoLHtwo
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
