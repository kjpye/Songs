\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "What the World Needs Now is Love"
%  subtitle    = "subtitle"
%  subsubtitle = "subsubtitle"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = "Burt Bacharach"
%  arranger    = "arranger"
%  opus        = "opus"

  poet        = "Hal David"
%  meter       = "meter"
%  piece       = "piece"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

global = {
  \key f \major
  \time 9/8
}

TempoTrack = {
  \set Score.tempoHideNote = ##t
  \tempo "With a jazz waltz feel" 4.=110
  s2.
}

RTa = { \textMark \markup { \box "1a" } s4.*3*4 }

RTb = {
    s4.*3
    \textMark \markup { \box "1b" } s4.*3*5
    \textMark \markup { \box "2a" } s4.*3*5
    \textMark \markup { \box "2b" } s4.*3*3
  }

RTc = {
  s4.*3*2
  \textMark \markup { \box "3a" } s4.*3*5
  \textMark \markup { \box "3b" } s4.*3*4
  \textMark \markup { \box "4a" } s4.*3*4
}

RTd = {
  \textMark \markup { \box "4b" } s4.*3*2
}

RTe = {
  \textMark \markup { \box "4b" } s4.*3*3
}

RTf = {
  s4.*3*2
  \textMark \markup\box "5a" s4.*3*3
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \override Score.VoltaBracket.musical-length = \musicLength 4.*3
%  \mark \markup { \box "1a" } s2.*4
  \RTa
  \repeat volta 2 {
    \RTb \RTc
    \alternative { \RTd \RTe }
  }
  \RTb \RTf
}

dynamicsSop = {
  \override DynamicTextSpanner.style = #'none
}

sopA = \relative {
  R4.*3*3 | r4. d' f |
}

sopB = \relative {
  c''2. 4. |
  a2. c,4. | c'2. 4. | a2.~4. | g4 f8 g4 d8 f4.~ | 4. d f |
  a2.~4 c,8 | a'4 g8 4. d4 f8 | c'2. 4. | a2. c,4. | c'2. 4. |
  a2.~4. | g4 f8 g4 d8 f4.~ | f d f |
}

sopC = \relative {
  a'4 g8 a2.~ | 2.~4. |
  r4. r4 e8 4 8 | 4. f g4 a8 | e4. 2.~ | 4. a4.~8 e4 | d4. f~8 a4 | % 3a
  g4. a~8 f4 | c8 d d~2.~ | 4. f~8 c4 | d4. f~8 a4 |
  g4. a~8 f4 | c8 d d~4.~4 e8 | f f f~2. | r4. d4 8 e4 f8 | % 4a
}

sopD = \relative {
  g'2.~4.~ | 4. d f |
}

sopE = \relative {
  g'2.~4.( | aes2.)~4.~ | 4. ees ges |
}

sopF = \relative {
  c''2.(~4. | d2.~4.) |
  g,2.(~8 d c) | d(f)~8~2.~ | 2. r4. |
}

soprano = {
  \global
  \sopA
  \repeat volta 2 {
    \sopB \sopC
    \alternative { \sopD \sopE }
  }
  \key ges \major \transpose f ges {\sopB \sopF}
  \bar "|."
}

sopranoSingle = {
  \global
  \sopA
  \sopB \sopC \sopD
  \sopB \sopC \sopE \key ges \major
  \transpose f ges {\sopB \sopF}
  \bar "|."
}

wordsA = \lyricmode {
  What the
}

wordsAempty = \lyricmode { "" "" }

wordsB = \lyricmode {
  world needs now is love, sweet love,
  It’s the on -- ly thing that there’s just too lit -- tle of.
  What the world needs now is love, sweet love,
  No, not just for some but for
}

wordsBempty = \lyricmode { \*35 "" }

wordsC = \lyricmode {
  ev -- ’ry- one.
  Lord, we don’t need an -- oth -- er moun -- tain,
  There are moun -- tains and hill -- sides e -- nough to climb;
  There are o -- ceans and riv -- ers e -- nough to cross,
  E -- nough to last till the end of time.
}

wordsDa = \lyricmode {
  "" "" ""
  Lord, we don’t need an -- oth -- er mead -- ow,
  There are corn -- fields and wheat -- fields e -- nough to grow;
  There are sun -- beams and moon -- beams e -- nough to shine,
  Oh, lis -- ten, Lord if you want to "" "" "" know
}

wordsDb = \lyricmode {
  Ev -- ’ry one.
  Lord, we don’t need an -- oth -- er mead -- ow,
  There are corn -- fields and wheat -- fields e -- nough to grow;
  There are sun -- beams and moon -- beams e -- nough to shine,
  Oh, lis -- ten, Lord if you want to know
}

wordsE = \lyricmode {
  ev -- ’ry one.
}

wordsOne     = { \wordsA \wordsB \wordsC \wordsA }
wordsTwo     = { \wordsAempty \wordsBempty \wordsDa \wordsA \wordsB \wordsE }
wordsSingle     = { \wordsA \wordsB \wordsC \wordsA \wordsB \wordsDb \wordsA \wordsB \wordsE }

wordsMidi = \lyricmode {
  "What " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nIt’s " "the " on "ly " "thing " "that " "there’s " "just " "too " lit "tle " "of. "
  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nNo, " "not " "just " "for " "some " "but " "for "
  "\nev" ’ry "one. "
  "\nLord, " "we " "don’t " "need " an oth "er " moun "tain, "
  "\nThere " "are " moun "tains " "and " hill "sides " e "nough " "to " "climb; "
  "\nThere " "are " o "ceans " "and " riv "ers " e "nough " "to " "cross, "
  "\nE" "nough " "to " "last " "till " "the " "end " "of " "time.\n"

  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nIt’s " "the " on "ly " "thing " "that " "there’s " "just " "too " lit "tle " "of. "
  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nNo, " "not " "just " "for " "some " "but " "for " Ev 'ry "one\n"
  "\nLord, " "we " "don’t " "need " an oth "er " mead "ow, "
  "\nThere " "are " corn "fields " "and " wheat "fields " e "nough " "to " "grow; "
  "\nThere " "are " sun "beams " "and " moon "beams " e "nough " "to " "shine, "
  "\nOh, " lis "ten, " "Lord " "if " "you " "want " "to " "know "

  "\nWhat " "the "
  "\nworld " "needs " "now " "is " "love, " "sweet " "love, "
  "\nIt’s " "the " on "ly " "thing " "that " "there’s " "just " "too " lit "tle " "of. "
  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nNo, " "not " "just " "for " "some " "but " "for "
  "\nev" "’ry " "one. "
}

wordsMidi = \lyricmode {
  "What " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nIt's " "the " on "ly " "thing " "that " "there's " "just " "too " lit "tle " "of. "
  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nNo, " "not " "just " "for " "some " "but " "for "
  "\nev" "'ry" "one. "
  "\nLord, " "we " "don't " "need " an oth "er " moun "tain, "
  "\nThere " "are " moun "tains " "and " hill "sides " e "nough " "to " "climb; "
  "\nThere " "are " o "ceans " "and " riv "ers " e "nough " "to " "cross, "
  "\nE" "nough " "to " "last " "till " "the " "end " "of " "time.\n"

  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nIt's " "the " on "ly " "thing " "that " "there's " "just " "too " lit "tle " "of. "
  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nNo, " "not " "just " "for " "some " "but " "for " Ev 'ry "one\n"
  "\nLord, " "we " "don't " "need " an oth "er " mead "ow, "
  "\nThere " "are " corn "fields " "and " wheat "fields " e "nough " "to " "grow; "
  "\nThere " "are " sun "beams " "and " moon "beams " e "nough " "to " "shine, "
  "\nOh, " lis "ten, " "Lord " "if " "you " "want " "to " "know "

  "\nWhat " "the "
  "\nworld " "needs " "now " "is " "love, " "sweet " "love, "
  "\nIt's " "the " on "ly " "thing " "that " "there's " "just " "too " lit "tle " "of. "
  "\nWhat " "the " "world " "needs " "now " "is " "love, " "sweet " "love, "
  "\nNo, " "not " "just " "for " "some " "but " "for "
  "\nev" "'ry " "one. "
}

dynamicsAlto = {
  \override DynamicTextSpanner.style = #'none
}

altoA = \relative {
  r4.*3*3 | r4. d' f |
}

altoB = \relative {
  g'2. 4. |
  f2. c4. | g'2. 4. | f2.~4. | d4 8 4 8 4.~ | 4. 4. 4. |
  e2.~4 c8 | e4 8 4. d4 f8 | g2. 4. | f2. c4. | g'2. 4. | % 2a
  f2.~4. | d4 8 4 8 4.~ | 4. 4. 4. |
}

altoC = \relative {
  e'4 8 2.~ | 2.~4. |
  r4. r4 c8 4 8 | 4. 4. 4 8 | 4. 2.~ | 4. 4.~8 4 | bes4. 4.~8 4 | % 3a
  d4. 4.~8 4 | a8 8 8~2.( | g4.) 4.~8 4 | bes4. 4.~8 4 |
  bes4. 4.~8 4 | a8 a a~4.~4 8 | c c c~2. | r4. b4 8 4 8 | % 4a
}

altoD = \relative {
  d'2.~4.~4. bes d |
}

altoE = \relative {
  d'2.~4.( | ees2.)~4.~ | 4. b ees  |
}

altoF = \relative {
  f'2.~4.~ | 2.~4. |
  e2.(bes4.) | a2.~4.~ | 2. r4. |
}

alto = {
  \global
  \altoA
  \repeat volta 2 {
    \altoB \altoC
    \alternative { \altoD \altoE }
  }
  \key ges \major \transpose f ges {\altoB \altoF}
}

altoSingle = {
  \global
  \altoA
  \altoB \altoC \altoD
  \altoB \altoC \altoE \key ges \major
  \transpose f ges {\altoB \altoF}
}

dynamicsTenor = {
  \override DynamicTextSpanner.style = #'none
}

tenorA = \relative {
  r4.*3*3 | r4. d f |
}

tenorB = \relative {
  c'2. 4. |
  a2. 4. | c2. 4. | a2.~4. | bes4 8 4 8 4.~ | 4. 4. 4. |
  c2.~4 8 | bes4 8 4. 4 8 | c2. 4. | a2. 4. | c2. 4. | % 2a
  a2.~4. | bes4 8 4 8 4.~ | 4. 4. 4. |
}

tenorC = \relative {
  a4 8 2.~ | 2.~4. |
  r4. r4 f8 4 8 | 4. 4. 4 8 | 4. 2.~ | 4. 4.~8 4 | ees4. 4.~8 4 | % 3a
  a4. 4.~8 4 | f8 f f~2.( | g4.) 4.~8 4 | ees4. 4.~8 4 |
  f4. 4.~8 4 | a8 a a~4.~4 8 | f8 8 8~2. | r4. f4 8 4 8 | % 4a
}

tenorD = \relative {
  g2.~4.~ | 4. d f |
}

tenorE = \relative {
  g2.~4.( | aes2.)~4.~ | aes4. ees ges |
}

tenorF = \relative {
  bes2.~4.~ | 2.~ 4. |
  g2.~4. | 2.~4.~ | 2. r4. |
}

tenor = {
  \global
  \tenorA
  \repeat volta 2 {
    \tenorB \tenorC
    \alternative { \tenorD \tenorE }
  }
  \key ges \major \transpose f ges {\tenorB \tenorF}
}

tenorSingle = {
  \global
  \tenorA
  \tenorB \tenorC \tenorD
  \tenorB \tenorC \tenorE \key ges \major
  \transpose f ges {\tenorB \tenorF}
}

dynamicsBass = {
  \override DynamicTextSpanner.style = #'none
}

bassA = \relative { R4.*3*3 | r4. d f | }

bassB = \relative {
  a,2. 4. |
  d2. 4. | a2. 4. | d2.~4. | bes4 8 4 8 4.~ | 4. 4. 4. |
  c2.~4 8 | 4 8 4. 4 8 | a2. 4. | d2. 4. | a2. 4. | % 2a
  d2.~4. | bes4 8 4 8 4.~ | 4. 4. 4. |
}

bassC = \relative {
  a,4 8 2.~ | 2.~4. |
  r4. r4 d8 a4 f8 | d'4. 4. 4 a8 | d4. 2.~ | 4. 4.~8 4 | c4. 4.~8 4 | % 3a
  f,4. 4.~8 a4 | bes8 8 8~2.~ | 4. 4.~8 4 | c4. 4.~8 4 |
  f4. 4.~8 c4 | bes8 8 8~4.~4 8 | d8 8 8~2. | r4. g,4 8 4 8 | % 4a
}

bassD = \relative {
  c2.~4.~ | 4. 4. 4. |
}

bassE = \relative {
  c2.~4.( | des2.)~4.~ | 4. 4. 4. |
}

bassF = \relative {
  bes,2.~4.~ | 2.~4. |
  c2.~4. | f,2.( c'4. | g2.) r4. |
}

bass = {
  \global
  \bassA
  \repeat volta 2 {
    \bassB \bassC
    \alternative { {\bassD} {\bassE} }
  }
  \section \key ges \major \transpose f ges {\bassB \bassF}
}

bassSingle = {
  \global
  \bassA
  \bassB \bassC \bassD
  \bassB \bassC \bassE \key ges \major
  \transpose f ges {\bassB \bassF}
}

pianoRHoneA = \relative {
  <a c e g>4. q q | <a c d f> q q | <a c e g> q q | <a c d f> d f |
}

pianoRHoneB = \relative {
  \vo c''2. 4. |
  a2. c,4. | c'2. 4. | a2.~4. | g4 f8 g4 d8 f4.~ | 4. d f | % 1b
  a2. 4 c,8 | a'4 g8 4. d4 f8 | c'2. 4. | a2. c,4. | c'2. 4. | % 2a
  a2.~4. | g4 f8 g4 d8 f4.~ | 4. d f |
}

pianoRHoneC = \relative {
  a'4 g8 a2.~ | 2.~4. |
  r4. r4 e8 4 8 | 4. f g4 a8 | e4. 2. | 4. a~8 e4 | d4. f4. 8 a4 | % 3a
  g4. a4. 8 f4 | c8 d d~2.~ | 4. f~8 c4 | d4. f~8 a4 |
  g4. a~8 f4 | c8 d d~4.~4 e8 | f f f~2. | r4. d4 8 e4 f8 | % 4a
}

pianoRHoneD = \relative {
  g'2.~4. | 4. <f, bes d> <g bes d f> |
}

pianoRHoneE = \relative {
  g'2.~4.( | aes2.)~4. | 4. <ges, b ees> <aes b ees ges> |
}

pianoRHoneF = \relative {
  a'2.~4. | 2.~4. |
  g2.~8 d c | d f~f~2.~ | 2. r4. | % 5a
}

pianoRHone = {
  \global
  \pianoRHoneA
  \repeat volta 2 {
    \pianoRHoneB \pianoRHoneC
    \alternative { {\pianoRHoneD} {\pianoRHoneE} }
  }
  \section \key ges \major \transpose f ges {\pianoRHoneB \pianoRHoneF}
}

pianoRHoneSingle = {
  \global
  \pianoRHoneA
  \pianoRHoneB \pianoRHoneC \pianoRHoneD
  \pianoRHoneB \pianoRHoneC \pianoRHoneE \key ges \major
  \transpose f ges {\pianoRHoneB \pianoRHoneF}
}

pianoRHtwoA = \relative { s4.*3*4 | }

pianoRHtwoB = \relative {
  <c' e g>4. q q |
  <a c f>4. q a | <c e g> q q | <a c f> q q | <bes d> q q~ | q q q | % 1b
  <c e>4. q q | <bes e> q bes | <c e g> q q | <a c f> q a | <c e g> q q | % 2a
  <a c f>4. q q | <bes d> q q~ | q q q |
}

pianoRHtwoC = \relative {
  <a cis e> q q | <g cis e> q q |
  <f a c>2. 4. | 2.~4. | 2.~4.~ | 2.~4. | <ees g bes>2.~4. | % 3a
  <a d>2.~4. | <f a>2.~4. | g2.~4. | <ees g bes>2.~4. |
  <f bes>2.~4. | a2.~4. | <f a c>2.~4. | <f b>2.~4. | % 4a
}

pianoRHtwoD = \relative {
  <bes d>2.~4.~ | q r r |
}

pianoRHtwoE = \relative {
  <bes d>2.~4.( | <b ees>2.)~4. | q r r |
}

pianoRHtwoF = \relative {
  <bes d f>4. q q | q q q |
  <g bes e>4. q <g bes> | <f a>2.~4.~ | 2. r4. |
}

pianoRHtwo = {
  \global \vt
  \pianoRHtwoA
  \repeat volta 2 {
    \pianoRHtwoB \pianoRHtwoC
    \alternative { {\pianoRHtwoD} {\pianoRHtwoE} }
  }
  \section \key ges \major \transpose f ges {\pianoRHtwoB \pianoRHtwoF}
}

pianoRHtwoSingle = {
  \global \vt
  \pianoRHtwoA
  \pianoRHtwoB \pianoRHtwoC \pianoRHtwoD
  \pianoRHtwoB \pianoRHtwoC \pianoRHtwoE \key ges \major
  \transpose f ges {\pianoRHtwoB \pianoRHtwoF}
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s4.*3\mf s4.*3*3 |
%  \repeat volta 2 {
%    s4.*3*14
%    \alternative {
%      { s4.*3*17 }
%      { s4.*3*5 }
%    }
%  }
}

pianoLHA = \relative { a,2.~4 8 | d2.~4 8 | a2. 4 8 | d4. r r | }

pianoLHB = \relative {
  a,2.~4 8 |
  d2.~4 8 | a2.~4 8 | d2.~4 8 | bes2.~4 8 | 2.~4 8 | % 1b
  c2.~4 8 | 2.~4 8 | a2.~4 8 | d2.~4 8 | a2.~4 8 | % 2a
  d2.~4 8 | bes2.~4 8 | 2.~4 8 |
}

pianoLHC = \relative {
  a,2.~4 8 | 4.~4 8 4 8 |
  d2. a4 f8 | d2.~4 a'8 | d2. a4 8 | d,4.~4 d'8 4 8 | c2. 4 8 | % 3a
  f,4. 4 8 g a c | bes2.~4 8 | 4. 4 8 4 8 | c2.~4 8 |
  <f, ees'>2. f4 c'8 |bes4.~4 8 4 8 | d2. 4. | g,2. 4. | % 4a
}

pianoLHD = \relative {
  c4.~4 8 4 8 | 4. 4. 4. |
}

pianoLHE = \relative {
  c4.~4 8 4 8 | des4.~4 8 4 8 | 4. 4. 4. |
}

pianoLHF = \relative {
  bes2.~4. 2.~4 8 |
  c2.~4 8 | f,4.~4 c8 4 8 | f,2. r4. |
}

pianoLH = {
  \global \vt
  \pianoLHA
  \repeat volta 2 {
    \pianoLHB \pianoLHC
    \alternative { {\pianoLHD} {\pianoLHE} }
  }
  \section \key ges \major \transpose f ges {\pianoLHB \pianoLHF}
}

pianoLHSingle = {
  \global \vt
  \pianoLHA
  \pianoLHB \pianoLHC \pianoLHD
  \pianoLHB \pianoLHC \pianoLHE \key ges \major
  \transpose f ges {\pianoLHB \pianoLHF}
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
        \new ChoirStaff <<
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
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
          >>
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
            \new Voice \pianoLH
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
%   \articulate
    <<
      <<
        \new ChoirStaff <<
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
            \addlyrics \wordsSingle
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsSingle
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsSingle
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsSingle
          >>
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
            \new Voice \pianoLH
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
    output-suffix = single-sop
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new ChoirStaff <<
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
            \addlyrics \wordsSingle
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsSingle}
          >>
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
            \new Voice \pianoLH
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
    output-suffix = single-alto
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsSingle
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsSingle}
          >>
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
            \new Voice \pianoLH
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
    output-suffix = single-tenor
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsSingle}
          >>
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
            \new Voice \pianoLH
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
    output-suffix = single-bass
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsSingle
          >>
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
            \new Voice \pianoLH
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
    output-suffix = singlepage-sop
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
        \new ChoirStaff <<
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
            \addlyrics \wordsSingle
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsSingle}
          >>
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
            \new Voice \pianoLH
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
    output-suffix = singlepage-alto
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
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
            \addlyrics \wordsSingle
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsSingle}
          >>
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
            \new Voice \pianoLH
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
    output-suffix = singlepage-tenor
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
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
            \addlyrics \wordsSingle
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \teeny \dynamicsBass
            \new Voice \bass
            \addlyrics {\tiny \wordsSingle}
          >>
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
            \new Voice \pianoLH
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
    output-suffix = singlepage-bass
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
        \new ChoirStaff <<
                                % Single soprano staff
          \new Staff = soprano \with {
            instrumentName = #"Soprano"
            shortInstrumentName = #"S"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = soprano} \teeny \dynamicsSop
            \new Voice \TempoTrack
            \new Voice \RehearsalTrack
            \new Voice \soprano
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \new Dynamics \with {alignAboveContext = alto} \teeny \dynamicsAlto
            \new Voice \alto
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            \accidentalStyle Score.modern
          }
          <<
            \magnifyStaff #4/7
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \teeny \dynamicsTenor
            \new Voice \tenor
            \addlyrics {\tiny \wordsSingle}
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
            \addlyrics \wordsSingle
          >>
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
            \new Voice \pianoLH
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

\book {
  \paper {
    output-suffix = midi
  }
  \score {
   \unfoldRepeats
%   \articulate
    <<
      <<
        \new ChoirStaff <<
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
                                % Single alto staff
          \new Staff = alto \with {
            instrumentName = #"Alto"
            shortInstrumentName = #"A"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
            \new Voice \alto
          >>
                                % Single tenor staff
          \new Staff = tenor \with {
            instrumentName = #"Tenor"
            shortInstrumentName = #"T"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "treble_8"
            \new Dynamics \with {alignAboveContext = tenor} \dynamicsTenor
            \new Voice \tenor
          >>
                                % Single bass staff
          \new Staff = bass \with {
            instrumentName = #"Bass"
            shortInstrumentName = #"B"
            midiInstrument = "choir aahs"
            \accidentalStyle Score.modern
          }
          <<
            \clef "bass"
            \new Dynamics \with {alignAboveContext = bass} \dynamicsBass
            \new Voice \bass
          >>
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
            \new Voice \pianoLH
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
