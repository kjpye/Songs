\version "2.27.6"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header{
    title = "Hark! The Herald Angels Sing"
    copyright = \today
}

global = \transpose g f {
  \time 4/4
  \key g \major
}

sopranomusic = \transpose g f \relative c' {
  \repeat volta 3 {
    d4 g g4. fis8 |
    g4 b b(a) |
    d d d4. c8 |
    b4 a b2 |
				%5
    d,4 g g4. fis8 |
    g4 b b(a) |
    d a a4. fis8 |
    fis4 e d2 |
    d'4 d d g, |
				%10
    c b b(a) |
    d d d g, |
    c b b(a) |
    e'4. e8 e4 d |
    c b c2 |
				%15
    a4 b8(c) d4. g,8 |
    g4 a b2 |
    e4. e8 e4 d |
    c b c2 |
    a4 b8(c) d4. g,8 |
				%20
    g4 a g2
  }
}

altomusic = \relative c' {
  \repeat volta 3 {
    c'4 4 4. 8 | 4 f f(e) | f e d g | f e f2 | c4 4 4. 8 |
    c4 f d2 | g4 b, c4. 8 | 4 b c2 | 4 4 4 f | g f f(e) |
    c4 4 4 f | g f f(e) | bes'4. 8 4 a | g fis g2 | e4 e f4. c8 |
    c4 e f2 | bes4. 8 4 a | g fis g2 | c,4 e f4. c8 | 4 e c2 |
  }
}

tenormusic = \relative c' {
  \repeat volta 3 {
    a4 4 4. g8 | f4 c'4 2 | 4 4 d d | c4 4 2 | 4 a4 4. g8 |
    f4 c' c(b) | c f e c | g4 8(f) e2 | c'4 4 4 4 | 4 4 2 |
    c4 c c c | 4 4 2 | d4. 8 4 ees | d c bes c8(d) | c4 4 4. a8 |
    a4 c4 2 | d4. 8 4 c | bes a bes2 | c4 bes a4. 8 | 4 bes4 2 |
  }
}

bassmusic = \relative c' {
  \repeat volta 3 {
    f4 f f c | a f c'2 | a4 a bes bes | c c f2 | a4 f c bes |
    a4 f f'2 |  e4 d c e | g4 g, c2 | c'4 4 4 a | e f c2 |
    c'4 4 4 a | e f c2 | bes4. 8 4 c | d d g a8(bes) | c4 bes a f |
    c4 c f2 | bes4. 8 4 a | g fis g2 | e4 bes' a4. 8 | c,4 4 f,2 |
  }
}

verseone = \lyricmode {
  \stanza "f 1. "
  Hark! the her- ald ang- els sing
  Glo- ry to the new- born King;
  Peace on earth and mer- cy mild,
  God and sin- ners re- con- ciled;
  Joy- ful all ye na- tions rise,
  Join the tri- umph of the skies,
  With th'an gel- ic host pro- claim,
  “Christ is born in Beth- le- hem.”
  Hark! the her- ald ang- els sing
  Glo- ry to the new- born King;
}

Mverseone = \lyricmode {
  "/Hark! " "the " "her" "ald " "ang" "els " "sing"
  "/Glo" "ry " "to " "the " "new" "born " "King;"
  "/Peace " "on " "earth " "and " "mer" "cy " "mild,"
  "/God " "and " "sin" "ners " "re" "con" "ciled;"
  "/Joy" "ful " "all " "ye " "na" "tions " "rise,"
  "/Join " "the " "tri" "umph " "of " "the " "skies,"
  "/With " "th'an" "gel" "ic " "host " "pro" "claim,"
  "/Christ " "is " "born " "in " "Beth" "le" "hem."
  "/Hark! " "the " "her" "ald " "ang" "els " "sing"
  "/Glo" "ry " "to " "the " "new" "born " "King;"
}

versetwo = \lyricmode {
  \stanza "mf 2. "
  Christ, by high- est heav'n a- dored,
  Christ, the ev- er- last- ing Lord,
  Late in time be- hold Him come,
  Off- spring of a vir- gin's womb:
  Veiled in flesh the God- head see,
  Hail th'in- car- nate De- it- y
  Pleased as man with man to dwell,
  Je- sus our Em- ma- nu- el
  Hark! the her- ald ang- els sing
  Glo- ry to the new- born King;
}

Mversetwo = \lyricmode {
  "\Christ, " "by " "high" "est " "heav'n " "a" "dored,"
  "/Christ, " "the " "ev" "er" "last" "ing " "Lord,"
  "/Late " "in " "time " "be" "hold " "Him " "come,"
  "/Off" "spring " "of " "a " "vir" "gin's " "womb:"
  "/Veiled " "in " "flesh " "the " "God" "head " "see,"
  "/Hail " "th'in" "car" "nate " "De" "it" "y"
  "/Pleased " "as " "man " "with " "man " "to " "dwell,"
  "/Je" "sus " "our " "Em" "ma" "nu" "el"
  "/Hark! " "the " "her" "ald " "ang" "els " "sing"
  "/Glo" "ry " "to " "the " "new" "born " "King;"
}

versethree = \lyricmode {
  \stanza "ff 3. "
  Hail the heav'n born Prince of Peace!
  Hail the Son of Right- eous- ness!
  Light and Life to all he brings,
  Ris'n with heal- ing in his wings;
  Mild he lays his glo- ry by,
  Born that man no more may die,
  Born to raise the sons of earth,
  Born to give them se- cond birth,
  Hark the he- rald an- gels sing
  Glo- ry to the new- born King.
}

Mversethree = \lyricmode {
  "\Hail " "the " "heav'n " "born " "Prince " "of " "Peace!"
  "/Hail " "the " "Son " "of " "Right" "eous" "ness!"
  "/Light " "and " "Life " "to " "all " "he " "brings,"
  "/Ris'n " "with " "heal" "ing " "in " "his " "wings;"
  "/Mild " "he " "lays " "his " "glo" "ry " "by,"
  "/Born " "that " "man " "no " "more " "may " "die,"
  "/Born " "to " "raise " "the " "sons " "of " "earth,"
  "/Born " "to " "give " "them " "se" "cond " "birth,"
  "/Hark " "the " "he" "rald " "an" "gels " "sing"
  "/Glo" "ry " "to " "the " "new" "born " "King."
}

\book
{
  \score {
    \new ChoirStaff <<
      \new Staff = "women" <<
	\new Voice = "sopranos" { \voiceOne \global \sopranomusic }
	\new Voice = "altos" { \voiceTwo \global \altomusic}
      >>
      \new Lyrics \lyricsto "sopranos" { \verseone}
%      \new Lyrics \lyricsto "sopranos" { \versetwo }
      \new Lyrics \lyricsto "sopranos" { \versethree }
      \new Staff = "men" <<
	\new Voice = "tenors" { \clef "bass" \voiceOne \global \tenormusic}
	\new Voice = "basses" { \voiceTwo\global \bassmusic}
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
  \score {
    \new ChoirStaff <<
      \new Staff = "women" <<
        \set Staff.midiInstrument = #"flute"
	\new Voice = "sopranos" { \voiceOne \global R1 \unfoldRepeats \sopranomusic }
        \set Staff.midiInstrument = #"clarinet"
	\new Voice = "altos" { \voiceTwo \global R1 \unfoldRepeats \altomusic}
      >>
      \new Lyrics \lyricsto "sopranos" { \Mverseone \Mversetwo \Mversethree}
      \new Staff = "men" <<
        \set Staff.midiInstrument = #"oboe"
	\new Voice = "tenors" { \clef "bass" \voiceOne \global R1 \unfoldRepeats \tenormusic}
        \set Staff.midiInstrument = #"bassoon"
	\new Voice = "basses" { \voiceTwo \global R1 \unfoldRepeats \bassmusic}
      >>
    >>
    \midi {
      \context {
	\Staff
	\remove "Staff_performer"
      }
      \context {
	\Voice
	\consists "Staff_performer"
      }
      \tempo 4 = 120
    }

  }
}
