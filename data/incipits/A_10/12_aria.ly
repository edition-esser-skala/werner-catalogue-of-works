\version "2.24.2"
\include "header.ly"

onehalftime = {
  \overrideTimeSignatureSettings
    1/2
    #1/8
    #'(4)
    #'((end . (((1 . 16) . (4 4)))))
}

ViolinoI = {
  \relative c' {
    \clef treble
    \onehalftime \key d \major \time 1/2 \tempoMarkup "Andante assai"
    a'8^\conSord d4 h8~
    h a~ a16 g fis8
    e cis'16 d e8 e~
    e d16 cis d4
    a'8 a,16( g) a( g) a8
    h4 g,
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \onehalftime \key d \major \time 1/2 \tempoMarkup "Andante assai"
    fis8^\conSord d16 e fis8 g~
    g fis~ fis d'
    cis16 h a4 g8~
    g fis16 e fis8 \tuplet 3/2 8 { e16 d cis }
    d4 r
    d'8 d,16( cis) d( cis) d8
  }
}

Soli = {
  \relative c' {
    \clef soprano
    \key d \major \time 1/2 \autoBeamOff \tempoMarkup "Andante assai"
    a'4. \tuplet 3/2 8 { g16[ a h] }
    h8[ a] r d
    cis16[ h] a4 g8
    g[ fis] r4
    a4. d8
    h32([ a) g8.] g32([ fis) e8.]
  }
}

SoliLyrics = \lyricmode {
  Zwi -- ſchen
  Forcht und
  Hoff -- _ nung
  ſeyn
  bringt dem
  Men -- ſchen
}

Continuo = {
  \relative c {
    \clef bass
    \onehalftime \key d \major \time 1/2 \tempoMarkup "Andante assai"
    d8 d d d
    d d d d
    a' a cis, cis
    d d d e
    fis fis fis fis
    g g g g
  }
}

BassFigures = \figuremode {
  r4. <6 4>8
  q <5 _+>4.
  r4 <6>8 <5>
  <9 4> <8 3>4.
  r2
  r
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff <<
        \set GrandStaff.instrumentName = "vl"
        \new Staff {
          \set Staff.instrumentName = "1"
          \ViolinoI
        }
        \new Staff {
          \set Staff.instrumentName = "2"
          \ViolinoII
        }
      >>
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "Esther"
        \new Voice = "Soli" { \dynamicUp \Soli }
      }
      \new Lyrics \lyricsto Soli \SoliLyrics
    >>
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
