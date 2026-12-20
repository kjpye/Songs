\version "2.27.6"

\include "../kjp.ly"
\include "articulate.ly"

today = #(strftime "%Y-%m-%d %H:%M:%S" (localtime (current-time)))

\header {
% centered at top
%  dedication  = "dedication"
  title       = "The First Nowell"
%  subtitle    = "Sankey No. X"
%  subsubtitle = "Sankey 880 No. Y"
%  instrument  = "instrument"
  
% arrangement of following lines:
%
%  poet    composer
%  meter   arranger
%  piece       opus

  composer    = \markup\smallCaps "English traditional"
  arranger    = "harmony from David Evans 1874–1948"
%  opus        = "opus"

%  poet        = \markup\smallCaps "poet"
  meter       = \markup\smallCaps "irregular"
  piece       = \markup\smallCaps "THE FIRST NOWELL"

% centered at bottom
% tagline     = "tagline" % default lilypond version
  tagline   = ##f
  copyright   = \today
}

global = {
  \key d \major
  \time 3/4
  \partial 4
}

RehearsalTrack = {
% \set Score.currentBarNumber = #5
  \textMark \markup { \box \bold "A" } s4 s2.*5
  \textMark \markup { \box \bold "B" }    s2.*7
  \textMark \markup { \box \bold "C" }    s2.*6
  \textMark \markup { \box \bold "D" }    s2.*5 s2
}

TempoTrack = {
  \set Score.tempoHideNote = ##t
  \tempo 4=120
}

soprano = \relative {
  fis'8(e) | d4.(e8) fis(g) | a2 b8(cis) | \slurDashed d4(cis) \slurSolid b | a2 \caesura \slurDashed b8(cis) \slurSolid | \slurDashed d4(cis) b |
  \slurDashed a4(b) \slurSolid cis | \slurDashed d(a) \slurSolid g | fis2 \caesura 8(e) | d4.(e8) \slurDashed fis8(g) \slurSolid | a2 b8(cis) | \slurDashed d4(cis) \slurSolid b | a2 \caesura \slurDashed b8(cis) \slurSolid |
  \slurDashed d4(cis) \slurSolid b4 | \slurDashed a4(b) \slurSolid cis | \slurDashed d4(a) \slurSolid g4 | fis2 \caesura
  \section \sectionLabel \markup\italic Refrain
  fis8(e) | d4.(e8) fis(g) | a2 d8(cis) |
  b2 4 | a2. \caesura | d4 cis b | a(b) cis | d(a) g | fis2
}

alto = \relative {
  d'4 | 2 4 | e2 4 | \slurDashed d(d) \slurSolid d8(e) | fis2 \slurDashed e8(8) \slurSolid | \slurDashed e4(4) \slurSolid fis4 |
  \slurDashed g4(fis) \slurSolid e | \slurDashed d8(e fis4) \slurSolid e | d2 cis4 | s2 \slurDashed d8(8) \slurSolid | e2 a4 | \slurDashed a4(a) \slurSolid gis | a2 \slurDashed a8(8) \slurSolid |
  \slurDashed a4(g) \slurSolid fis | \slurDashed g(fis) \slurSolid e4 | \slurDashed d8(e fis4) \slurSolid e | d2 cis4 | d2 4 | e2 d8(e) |
  fis4(a) gis | a2. | a4 a g | fis2 a4 | a8(g fis4) e | d2 
}

tenor = \relative {
  a8(g) | fis4.(g8) a(d) | d4(cis) b | \slurDashed a(a) \slurSolid b8(cis) | d2 \slurDashed b8(a) \slurSolid | \slurDashed a4(4) \slurSolid b4 |
  \slurDashed e4(d) \slurSolid cis8(b) | \slurDashed a8(b a4) \slurSolid a | a2 8(g) | a4.(g8) \slurDashed a(b) \slurSolid | a2 fis'8(e) | \slurDashed d4(e) \slurSolid d | c2 \slurDashed d8(e) \slurSolid |
  \slurDashed a,4(a) \slurSolid b | \slurDashed e(d) \slurSolid cis8(b) | \slurDashed a8(b a4) \slurSolid a | a2 8(g) | fis2 d'4 | d(cis) a |
  a4(fis') e8(d) | cis2. | d4 d d | 2 e4 | a,8(b d4) cis | d2
}

bass = \relative {
  d4 | 2 8(b) | a4(a') g | \slurDashed fis4(4) \slurSolid g | d2 \slurDashed g8(8) \slurSolid | \slurDashed fis4(e) \slurSolid d |
  \slurDashed cis(d) \slurSolid e | \slurDashed fis8(g a4) \slurSolid a, | d2 a'8(g) | fis4.(e8) \slurDashed d(d) \slurSolid | d4(cis) d8(cis) | \slurDashed b4(cis8 d) \slurSolid e4 | a,4(a') \slurDashed a8(g) \slurSolid |
  \slurDashed fis4(e) \slurSolid d | \slurDashed cis(d) \slurSolid e | \slurDashed fis8(g a4) \slurSolid a, | d2 a4 | b2 4 | a2 fis'8(e) |
  d2 e4 | a2(g4) | fis4 4 g8(b) | d(cis b4) a8(g) | fis(g a4) a, | d2
}

chorus = \lyricmode {
  Now -- ell, now -- ell, now -- ell, now -- ell,
  born is the King of  Is -- ra -- el.
}

chorusMen = \lyricmode {
}

verses = 6

wordsOne = \lyricmode {
  \stanza "1."
  The first now -- ell the \nom an -- gel \yesm did say
  \nom was to cer -- tain poor shep -- herds in fields as they lay, \yesm
  in fields where they lay \nom keep -- ing \yesm their sheep
  \nom on a cold win -- ter’s \yesm night that was so deep.
}
  
%wordsTwo = \lyricmode {
%  \stanza "2."
%  When they looked up they saw a star
%  \nom shin -- ing \yesm in the east, be -- yond them far,
%  and to the earth it gave great light
%  and \nom so it con -- tin -- ued \yesm both day and night.
%}
  
% U3A version
wordsTwo = \lyricmode {
  \stanza "2."
  They look -- ed up and saw a star
  \nom shin -- ing \yesm in the east, be -- yond them far,
  and to the earth it gave great light
  and \nom so it con -- tin -- ued \yesm both day and night.
}
  
wordsThree = \lyricmode {
  \stanza "3."
  And by the light of that same star
  three wise men came from count -- ry far;
  to seek \nom for a \yesm king was their in -- tent,
  \nom and to fol -- low the \yesm star \nom where -- ev -- er \yesm it went.
}
  
wordsFour = \lyricmode {
  \stanza "4."
  This star drew nigh to the north- west;
  \nom ov -- er \yesm Beth -- le -- hem it took its rest,
  and there it did both stop and stay
  right \nom ov -- er the \yesm place where Je -- sus lay.
}
  
wordsFive = \lyricmode {
  \stanza "5."
  The ent -- ered in those wise men three
  and rev -- ’rent -- ly, up -- on their knee,
  they off -- ered there in his pre -- sence
  their gold and myrrh and frank -- in -- cense.
}
  
%wordsSix = \lyricmode {
%  \stanza "6."
%  Now let us all with one ac -- cord
%  sing prais -- es to our heaven -- ly Lord,
%  who brought forth heaven and earth from nought,
%  and with his blood man -- kind has bought.
%}
  
% U3A version
wordsSix = \lyricmode {
  \stanza "6."
  Then let us all with one ac -- cord
  sing prais -- es to our heaven -- ly Lord,
  that hath made heaven and earth from nought,
  and with his blood man -- kind hath bought.
}
  
wordsMidi = \lyricmode {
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

#(set-global-staff-size 18)

\book {
  \paper {
    output-suffix = repeat
  }
  \score {
        \new ChoirStaff <<
                                  % Joint soprano/alto staff
          \new Staff = women \with { printPartCombineTexts = ##f }
          <<
            \new Voice \RehearsalTrack
            \new Voice \TempoTrack
            \new NullVoice = "aligner" \keepWithTag #'dash \soprano
            \new Voice \partCombine #'(2 . 88) { \global \keepWithTag #'dash \soprano \bar "|." } { \global \keepWithTag #'dash \alto }
            \new Lyrics \lyricsto "aligner" { \wordsOne \chorus }
            \new Lyrics \lyricsto "aligner"   \wordsTwo
%            \new Lyrics \lyricsto "aligner"   \wordsThree
%            \new Lyrics \lyricsto "aligner"   \wordsFour
%            \new Lyrics \lyricsto "aligner"   \wordsFive
            \new Lyrics \lyricsto "aligner"   \wordsSix
          >>
                                  % Joint tenor/bass staff
          \new Staff = men \with { printPartCombineTexts = ##f }
          <<
            \clef "bass"
            \new Voice \partCombine #'(2 . 88) { \global \keepWithTag #'dash \tenor } { \global \keepWithTag #'dash \bass }
            \new NullVoice = alignerT { \keepWithTag #'dash \tenor }
          >>
          \new Lyrics \with {alignAboveContext = men} \lyricsto alignerT \chorusMen
        >>
    \layout {
      indent = 1.5\cm
      \pointAndClickOff
      \context { \Staff
                 \RemoveAllEmptyStaves
                 autoBeaming = ##f
      }
    }
  }
}

singlescore = {
        \new ChoirStaff <<
                                  % Joint soprano/alto staff
          \new Staff = women \with { printPartCombineTexts = ##f }
          <<
            \new Voice { \repeat-verses \verses \RehearsalTrack }
            \new Voice { \repeat-verses \verses \TempoTrack }
            \new NullVoice = "aligner" { \repeat-verses \verses \soprano }
            \new Voice \partCombine #'(2 . 88) { \global \repeat-verses \verses \soprano \bar "|." }
                                    { \global \repeat-verses \verses { \alto \nl } \bar "|." }
            \new Lyrics \lyricsto "aligner" { \wordsOne   \chorus
                                              \wordsTwo   \chorus
                                              \wordsThree \chorus
                                              \wordsFour  \chorus
                                              \wordsFive  \chorus
                                              \wordsSix   \chorus
                                            }
          >>
                                  % Joint tenor/bass staff
          \new Staff = men \with { printPartCombineTexts = ##f }
          <<
            \clef "bass"
            \new Voice \partCombine #'(2 . 88) { \global \repeat-verses \verses { \tenor \nl } }
                                    { \global \repeat-verses \verses \bass }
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
