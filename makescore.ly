\version "2.27.6"

%% Experimental lilypond score generation
                            
layout-pdf = \layout {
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
                            
layout-midi = \midi {
  \context {
    \Staff
    \consists "Dynamic_performer"
  }
  \context {
    \Voice
    \remove "Dynamic_performer"
  }
}
                            
instrument-names =
#'(
      (soprano  . (Soprano    "S"))
     (alto     . (Alto       "A"))
      (tenor    . (Tenor      "T"))
      (bass     . (Bass       "B"))
)
                            
parts = #'(soprano alto tenor bass)

make-partname =
#(define-scheme-function (part) (string?)
  part
)
                            
make-instrumentname =
#(define-scheme-function (part) (string?)
  "Soprano"
)
                            
make-shortinstrumentname =
#(define-scheme-function (part) (string?)
  "S"
)

#(define shrink? #f)
#(set! shrink? #f)
                            
make-dynamicssize =
#(define-scheme-function (part) (markup?)
  (if shrink? "\teeny" "")
)
                            
make-wordssize =
#(define-scheme-function (part) (string?)
  (if shrink? "\tiny" "")
)

make-magnify =                            
#(define-scheme-function (part) (string?)
 (if shrink? "\\magnifyStaff 4/7" " ")
)
                            
make-single-vocal-staff =
#(define-music-function (part) (string?)
  (let
     ((part-name (make-partname part))
      (instrument-name (make-instrumentname part))
      (short-instrument-name (make-shortinstrumentname part))
      (dynamics-size (make-dynamicssize part))
      (words-size (make-wordssize part))
      (magnify (make-magnify part)))
      (display magnify)
    #{
    \new Staff = "#(staff-name)" \with {
      instrumentName = "#(instrument-name)"
      shortInstrumentName = "#(short-instrument-name)"
    }
    <<
      #(magnify)
      \new Dynamics \with {alignAboveContext = #staff-name} #dynamics-size #dynamics-part
      \new Voice \#(part-name)
      \addlyrics {\words-size \#(lyrics-name)}
    >>
  #}
))

soprano = \relative { c'4 d e f }

#(display (make-magnify "soprano"))
#(display (make-single-vocal-staff "soprano"))

make-vocal-staves =
#(define-music-function () ()
  (map-in-order make-single-vocal-staff parts)
)
                            
instruments = #'(chordname fretboard piano percussion)

make-staves =
#(define-music-function
  ()
  ()
  make-vocal-staves
  (map-in-order make-instrumentstaff instruments)
)
                            
make-pdf =
#(define-void-function
   (instrumentName bookSuffix musicContent)
   (string? string? ly:music?)
   (let ((layout layout-pdf))
     (ly:make-book paper header (scorify-music musicContent))
   )
)

make-midi =
#(define-void-function
   (instrumentName bookSuffix musicContent)
   (string? string? ly:music?)
   (let ((layout layout-midi))
     (ly:make-book paper header (scorify-music musicContent))
   )
)
