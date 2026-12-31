\version "2.27.6"

\include "kjp.ly"
\include "predefined-guitar-fretboards.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "I Wanna Go Back to Dixie"
%  subtitle    = "subtitle"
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
  \key bes \major
  \time 2/4
  \partial 4
}

TempoTrack = {
  \set Score.tempoHideNote = ##t
  \tempo "A little too fast" 4=120
  s4 s2*4 |
  \repeat volta 2 {
    s2*26 |
    \alternative {
      { s2*14 | \tempo "Slower" 4=100 s2*8 |}
      { s2*2 | \tempo "Slower" 4=100 s2*4 | \tempo "Back to tempo" 4=120 s2*6 | }
    }
  }
}

RehearsalTrack = {
%  \set Score.currentBarNumber = #5
  \textMark \markup\box "1a" s4 s2*3 s4
  \textMark \markup\box "1b" s4
  \repeat volta 2 {
    s2*4
    \textMark \markup\box "1c"    s2*4
    \textMark \markup\box "1d"    s2*4
    \textMark \markup\box "2a"    s2*4
    \textMark \markup\box "2b"    s2*4
    \textMark \markup\box "2c"    s2*4
    \textMark \markup\box "2d"    s2*2
    \alternative {
      {
        s2*2
        \textMark \markup\box "3a"    s2*4
        \textMark \markup\box "3b"    s2*4
        \textMark \markup\box "3c"    s2*4
        \textMark \markup\box "3d"    s2*4
        \textMark \markup\box "4a"    s2*4
      }
      {
        \textMark \markup\box "4b"    s2*4
        \textMark \markup\box "4c"    s2*4
        \textMark \markup\box "4d"    s2*4
      }
    }
  }
}

ChordTrack = \chordmode {
  s4 s2*3 s4
  f4:7 \repeat volta 2 {
    bes4 f:7 bes4 s16 bes8.:7 ees2 s4 e:dim |
    bes4 f:m g2:7 c:7 f:7 |
    bes2 bes:7 ees s4 e:dim |
    bes2 c:7 f:7 s | % 2a
    bes2 s bes:7 s |
    ees2 s4. ges8/e bes4 b:dim f2:7 |
    bes4 b:dim f2:7 |
    \alternative {
      {
        bes4 f:m6 g2:7 |
        c2:7 f:7 bes f:7 | % 3a
        bes4 bes:7 ees ees:m bes bes:7 ees ees:m |
        bes4 bes:7 ees s16 ees8.:m ees4 f:7 bes2 |
        f2:7 f:dim f:7 s |
        f2:7 f:dim f:7 s | % 4a
      }
      {
        bes4 b:dim f:7 bes8 f:7 bes2 f4:7/bes bes |
        s4 aes g2:7 c:7 f:7 |
        bes2 s f:7 bes |
      }
    }
  }
}

melodyA = \relative {
  r4 | R2*3 | r4 \section
  f'4
}

melodyB = \relative {
  f'16 f d8 ees e |
  \tag #'dash {f8 d r16 bes'  bes bes   |}
  \tag #'v1   {f8 d r16 bes'8     bes16 |}
  \tag #'v2   {f8 d r16 bes'  bes bes   |}
  bes8 g gis a | b g g g |
  f8 f f f | % 1c
  \tag #'dash {g8 f16 g~g  f d8 |}
  \tag #'v1   {g8 f16 g~g(f) d8 |}
  \tag #'v2   {g8 f16 g~g f  d8 |}
  c2~ | 8 f f f |
  f8 f f f | ees d c bes | bes'8 8 8 8 |
  \tag #'dash {<<{\vt \teeny a8 a g g} \new Voice {\vo \normalsize a8 g r g}>> \normalsize |}
  \tag #'v1   {a8 g r g |}
  \tag #'v2   {a8 a g g |}
  \ov f8 f f f | bes g bes c~ | % 2a
  \tag #'dash {<<{\vo c8 f,16 f g8 f | gis f a} \new Voice {\vt c8 r r4 | r4 r8}>> f,8 \ov |}
  \tag #'v1   {c'8 f,16 f g8 f | gis f a f |}
  \tag #'v2   {c'8 r r4 | r4 r8 f8 |}
  d8 8 8 8 | c bes4 16 c | d8 d d d | % 2b
  \tag #'dash {c8 bes4 16 16 |}
  \tag #'v1   {c8 bes4 16 16 |}
  \tag #'v2   {c8 bes4 8     |}
  c8 bes8 8 8 | % 2c
  \tag #'dash {<<{\vt \teeny c8 bes16 [ c~ ] 16 [ bes ] ges8} \new Voice {\vo \normalsize c8 b aes ges}>> \normalsize |}
  \tag #'v1   {c8 b aes ges |}
  \tag #'v2   {c8 bes16 [ c~ ] 16 [ bes ] ges8 |}
  \ov f2~ | 
  \tag #'dash {f4 r16 bes16 16 16 |}
  \tag #'v1   {f4 r8        bes8  |}
  \tag #'v2   {f4 r16 bes16 16 16 |}
  bes8 g f d | g f r16 bes8 16 |
}

melodyC = \relative {
  bes'8 g f d | g f r16 8 fis16 |
  g8 bes g bes | d8 4. | d4\glissando bes |
  \override NoteHead.style = #'cross r4_\markup\italic "(Spoken)" r16 f8 16 \section
  bes8 8 8 8 | 8 16 16~16 16 8 | 8 16 16~16 16 8 | 16 8 16~16 16 8 | % 3b
  bes16 8 16~16 16 16 16 | 8 16 16~16 16 8 | 8 8 8 8 | 4 \revert NoteHead.style f8_\markup\italic "(Sung)" 8 |
  g8 f f f | g f f f | g16 ges f4.~ | 4 8 8 |
  g8 f f f | g f f f | g16 ges f4.~ | 4\fermata 4 \section | % 4a
}

melodyD = \relative {
  bes'8 g f d | g f bes, c | d2 | ees4 f |
  f4. 8 | d4 f | g2 | a4 a |
  bes2~ | 4 r | R2 | R |
}

melody = \relative {
  \global \override Score.VoltaBracket.musical-length = \musicLength 1
  \melodyA
  \repeat volta 2 {
    \keepWithTag #'dash \melodyB
    \alternative {
      {
        \melodyC
      }
      {
        \melodyD
      }
    }
  }
}

melodySingle = \relative {
  \global
  \melodyA
  \keepWithTag #'v1 \melodyB \melodyC
  \keepWithTag #'v2 \melodyB \melodyD
}

dynamicsMelody = {
  \override DynamicTextSpanner.style = #'none
}

wordsOne = \lyricmode {
  I wan -- na go back to Dix -- ie
  Take _ me back to dear ol’ Dix -- ie,
  That’s the on -- ly li’l ol’ place for li’l _ ol’ me. __
  Ol’ times there are not for -- got -- ten,
  Whup -- pin’ up slaves and sell -- in’ cot -- ton,
  _ And wait -- in’ for the Rob -- ert E. Lee. __
  "(It" was nev -- er there on "time.)"
  I’ll go back to the Swa -- nee
  Where pel -- lag -- ra makes you scraw -- ny,
  And the hon -- ey -- suck -- le clut -- ters _ up the vine. __
  _ I _ real -- ly am a -- fix -- in’
  To go home and start a -- mix -- in’
  Down be -- low that Ma -- son- Dix -- on line. _

  Won't -- cha come with me to Al -- a -- bam -- my.
  Back to the arms of my dear ol’ Mam -- my,
  Her cook -- in’s lous -- y and her hands are clam -- my,
  But what the hell, it’s home.
  Yes, for par -- a -- dise the South -- land is my nom -- i -- nee. __
  Jes’ give me a ham hock and a grit of hom -- i -- ny. __
  I
}

wordsTwo = \lyricmode {
  _ wan -- na go back to Dix -- ie
  I wan -- na be a Dix -- ie pix -- ie
  And eat corn -- pone till it’s com -- in’ out of my ears. __
  I wan -- na talk with South -- ern gen -- tle -- men
  And put my white sheet on a -- gain,
  I ain’t seen one good lynch -- in’ in years. __
  "" _ _ _ _ _ _
  The land of the boll wee -- vil,
  Where the laws are me -- di -- e -- val,
  Is _ call -- in’ me to come and nev -- er -- more roam. __

  I wan -- na go back to the South -- land, That y’
  \repeat unfold 80 \skip 1
  all and ‘shet -- ma -- mouth’ land,
  Be it ev -- er so dec -- a -- dent,
  there’s no place like home. __
}

wordsSingle = \lyricmode {
  I wan -- na go back to Dix -- ie
  Take me back to dear ol’ Dix -- ie,
  That’s the on -- ly li’l ol’ place for li’l ol’ me. __
  Ol’ times there are not for -- got -- ten,
  Whup -- pin’ up slaves and sell -- in’ cot -- ton,
  And wait -- in’ for the Rob -- ert E. Lee. __
  "(It" was nev -- er there on "time.)"
  I’ll go back to the Swa -- nee
  Where pel -- lag -- ra makes you scraw -- ny,
  And the hon -- ey -- suck -- le clut -- ters up the vine. __
  I real -- ly am a -- fix -- in’
  To go home and start a -- mix -- in’
  Down be -- low that Ma -- son- Dix -- on line. _

  Won't -- cha come with me to Al -- a -- bam -- my.
  Back to the arms of my dear ol’ Mam -- my,
  Her cook -- in’s lous -- y and her hands are clam -- my,
  But what the hell, it’s home.
  Yes, for par -- a -- dise the South -- land is my nom -- i -- nee. __
  Jes’ give me a ham hock and a grit of hom -- i -- ny. __
  I wan -- na go back to Dix -- ie
  I wan -- na be a Dix -- ie pix -- ie
  And eat corn -- pone till it’s com -- in’ out of my ears. __
  I wan -- na talk with South -- ern gen -- tle -- men
  And put my white sheet on a -- gain,
  I ain’t seen one good lynch -- in’ in years. __
  The land of the boll wee -- vil,
  Where the laws are me -- di -- e -- val,
  Is call -- in’ me to come and nev -- er -- more roam. __

  I wan -- na go back to the South -- land,
  That y’ all and ‘shet -- ma -- mouth’ land,
  Be it ev -- er so dec -- a -- dent,
  there’s no place like home. __
}

midiWords = \lyricmode {
  "I " wan "na " "go " "back " "to " Dix "ie "
  "\nTake " "me " "back " "to " "dear " "ol’ " Dix "ie, "
  "\nThat’s " "the " on "ly " "li’l " "ol’ " "place " "for " "li’l " "ol’ " "me. " 
  "\nOl’ " "times " "there " "are " "not " for got "ten, "
  "\nWhup" "pin’ " "up " "slaves " "and " sell "in’ " cot "ton, "
  "\nAnd " wait "in’ " "for " "the " Rob "ert " "E. " "Lee. " 
  "\n(It " "was " nev "er " "there " "on " "time.) "
  "\nI’ll " "go " "back " "to " "the " Swa "nee "
  "\nWhere " pel lag "ra " "makes " "you " scraw "ny, "
  "\nAnd " "the " hon ey suck "le " clut "ters " "up " "the " "vine. " 
  "\nI " real "ly " "am " a fix "in’ "
  "\nTo " "go " "home " "and " "start " a mix "in’ "
  "\nDown " be "low " "that " Ma son Dix "on " "line. " ""

  "\nWon't" "cha " "come " "with " "me " "to " Al a bam "my. "
  "\nBack " "to " "the " "arms " "of " "my " "dear " "ol’ " Mam "my, "
  "\nHer " cook "in’s " lous "y " "and " "her " "hands " "are " clam "my, "
  "\nBut " "what " "the " "hell, " "it’s " "home. "
  "\nYes, " "for " par a "dise " "the " South "land " "is " "my " nom i "nee. " 
  "\nJes’ " "give " "me " "a " "ham " "hock " "and " "a " "grit " "of " hom i "ny. " 
  "\nI " wan "na " "go " "back " "to " Dix "ie "
  "\nI " wan "na " "be " "a " Dix "ie " pix "ie "
  "\nAnd " "eat " corn "pone " "till " "it’s " com "in’ " "out " "of " "my " "ears. " 
  "\nI " wan "na " "talk " "with " South "ern " gen tle "men "
  "\nAnd " "put " "my " "white " "sheet " "on " a "gain, "
  "\nI " "ain’t " "seen " "one " "good " lynch "in’ " "in " "years. " 
  "\nThe " "land " "of " "the " "boll " wee "vil, "
  "\nWhere " "the " "laws " "are " me di e "val, "
  "\nIs " call "in’ " "me " "to " "come " "and " nev er "more " "roam. " 

  "\nI " wan "na " "go " "back " "to " "the " South "land, "
  "\nThat " "y’ " "all " "and " ‘shet ma "mouth’ " "land, "
  "\nBe " "it " ev "er " "so " dec a "dent, "
  "\nthere’s " "no " "place " "like " "home. " 
}

pianoRHone = \relative {
  \global
  f'8 d \section | bes bes bes16 c d ees | f8 f f d |
  <f a ees' f>16-> 8-> 16-> <g bes ees f>8-> <gis b ees f>-> |
  <a c ees f>4-> \section
  <c, ees f>4 \section % 1b
  \repeat volta 2 {
    <d f>16 16 <bes d>8 <c ees> <cis e> | <d f> <bes d> r16 <d bes'>8 16 |
    <g bes>8 <ees g> <f gis> <fis a> | <g bes> <ees g> <des g> q |
    <d f>8 8 <c f> q | <b g'> f'16 q~q f <b, d>8 | \vo c2 ~ | % 1c
    4 \ov <bes ees f>8 <c ees f> |
    <d f>8 8 8 8 | <aes ees'> <aes d> <aes c> <aes bes> | % 1d
    <g' bes>8 8 8 8 | <f a> <ees g> r <des g> |
    <d f>8 8 8 8 | <e bes'> g q \vo <ees c'>~ | c'2~ | 4. f,8 | % 2a
    d'8 8 8 8 | c bes4 16 c | d8 8 8 8 | c bes4 16 16 |
    \ov c8 bes8 8 8 | c <ees, bes'> aes <des, ges> \vo | % 2c
    f2~ | 4 r8 bes |
    \ov bes8 <d, g> f d | g <ees f> r16 bes'8 16 | % 2d
    \alternative {
      {
        bes8 <d, g> f <c d> | <b g'> <b f'> r16 q8 fis'16 |
        <bes, g'>8 <e bes'> <bes g'> <ees bes'> | % 3a
        \vo d'8 4. \ov | <d, f bes>2 | <a c ees f> \section |
        r8 <d' bes'> [ r <d aes'> ] | r <ees g> [ r <ees ges> ] | % 3b
        r8 <d bes'> [ r <d aes'> ] | r <ees g> [ r <ees ges> ] |
        r8 <d bes'> [ r <d aes'> ] | r <ees g> [ r <ees ges> ] | % 3c
        r8 <d f> [ r <c ees> ] | <bes d>4 \breathe f8 f |
        g8 f f f | g f f f | g16 ges f8 e16(f a c | f4) f,8 f |
        g8 f f f | g f f f | g16 ges f8 e16(f a c | f4\fermata) f, \section | % 4a
      }
      {
        bes8 <d, g> f d | g <ees f> bes c | <bes d>2 | <c ees>4 <d f> |
        <d f>4. <c ees>8 | <b d>4 <b f'> | \vo g'2 | a4 8 r |
        \ov bes,8 8 16 c d ees | f8 f f d | % 4d
        <f a ees f>16-> 8-> 16-> <f a ees g>8-> <a c ees a>-> | <bes d f bes>4-.-^ r |
      }
    }
  }
  \bar "|."
}

pianoRHtwo = \relative {
  \global \vt
  s4 | s2*3 | s4
  s4 |
  \repeat volta 2 {
    s2*4 |
    s2*2 | r8 <e bes'>8 [ r q ] | <ees a>4 s |
    s2*4 |
    s2*2 | r8 <ees' f>16 16 <ees g>8 <ees f> | <ees gis> <ees f> <ees a> ees | % 2a
    <d f>2~ | 2 | 2~ | 2 |
    s2*2 | r8 <bes d> [ r <aes d> ] | r <a ees'> r4 |
    s2*2 |
    \alternative {
      {
        s2*2 |
        s2*4 \section | s2*12 | % 3
        s2*4 |
      }
      {
        s2*4 |
        s2*2 | r8 <bes c e> [ r q ] | r <c ees f> r f16 d |
        s2*4 |
      }
    }
  }
}

dynamicsPiano = {
  \override DynamicTextSpanner.style = #'none
  s4\f | s2*3 s4
  s4\mf |
  \repeat volta 2 {
    s2-\markup "a tempo" | s2*11 |
    s2*2 | s8 s4.-\markup "poco rit." | s2 | % 2a
    s2-\markup\upright freely | s2*3 |
    s2-\markup "a tempo" | s2*5 |
    \alternative {
      {
        s2*2 |
        s2*16 | % 3
        s2*4 |
      }
      { s2-\markup "ritard." | s2*6 | s4 s\< | s2\f | s2*3 | }
    }
  }
}

pianoLHone = \relative {
  \global
  f8 d \section | bes8 8 16 c d ees | f8 f f d |
  f,16-> 8-> 16-> g8-> gis-> | a4-> \section
  f'4 \section
  \repeat volta 2 {
    bes,8 f' f, f' | bes, f' d <f aes> | ees bes' bes, bes' | ees, bes' e, bes' |
    bes,8 <f' bes> aes, <f' aes> | g, <f' g> a, b | c4 g | a8 f g a |
    bes8 f' f, f' | bes, f' c d | ees bes' bes, bes' | ees, bes' e, bes' |
    f8 bes bes, bes' | c, bes' c,4 | <f, f'>2~ | q | % 2a
    <bes f' bes>2~ | q | <bes f' aes>~ | q |
    ees8 <g bes> bes, q | ees q des <e bes'> | d4 b | c f, |
    bes8 <f' bes> b, <f' aes> | c <f a> f, f' |
    \alternative {
      {
        bes,8 <f' bes> aes, <f' aes> | g, <f' g> a, b |
        c8 g' e c~ | c f, g a | bes2 | f' | \section % 3a
        bes8 <d f> aes q | g <bes ees> ges q | % 3b
        a8 <d f> aes q | g <bes ees> ges q |
        bes8 <d f> aes q | g <bes ees> ges q | % 3c
        f8 <bes d> ees, <a c> | <d, f bes>4\breathe r |
        <f a c ees>2 | <f aes b d> | <f a c ees>~ | q |
        q2 | <f aes b d> | <f a c ees>~ | 4\fermata r \section | % 4a
      }
      {
        bes,8 <f' bes> b, <f' aes> | c <f a> d ees | <bes f'>2 | 4 4 |
        <bes bes'>4 <aes aes'> | <g f'> d' | e8 [ r c ] r | f r f, f'16 d |
        bes8 8 16 c d ees | f8 f f d | f16-> 8-> 16-> ees8-> c-> | bes4-.-^ bes,8-. r |
      }
    }
  }
}

pianoLHtwo = \relative {
  \global \vt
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
          \new Staff = melody \with {
          }
          <<
            \new Voice \RehearsalTrack
            \new Dynamics \TempoTrack
            \new Dynamics \with {alignAboveContext = melody} \dynamicsMelody
            \new Voice \keepWithTag #'dash \melody
            \addlyrics \wordsOne
            \addlyrics \wordsTwo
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

#(set-global-staff-size 19)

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
