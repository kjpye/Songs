\version "2.27.6"

dynamicsSop = { s2 s\f }
dynamicsAlto = { s2 s\mp }
soprano = \relative { c'4 d e f }
alto = \relative { a4 b c d }
wordsSop = \lyricmode { soprano words three four }
wordsAlto = \lyricmode { alto words three four }

testscore = {
  \new Choirstaff <<
    \new Staff = soprano \with {
      instrumentName = Soprano
      shortInstrumentName = S
    }
    <<
      \new Dynamics \with {alignAboveContext = soprano} \dynamicsSop
      \new Voice \soprano
      \addlyrics \wordsSop
    >>
    \new Staff = alto \with {
      instrumentName = Alto
      shortInstrumentName = A
    }
    <<
      \new Dynamics \with {alignAboveContext = alto} \dynamicsAlto
      \new Voice \alto
      \addlyrics \wordsAlto
    >>
  >>
}


\displayMusic \testscore

\book { \score \testscore }



