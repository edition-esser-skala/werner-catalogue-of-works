\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key a \minor \time 3/4 \tempoMarkup "Larghetino"
    \once \override Staff.TimeSignature.style = #'single-number
  a'8.[^\partVi e'16 d8. c16 h8. a16]
  gis32 a h8. e,4 dis8 a'
  gis32 a h8. e,4 dis8 a'
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
