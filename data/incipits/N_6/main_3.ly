\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key a \major \time 3/8 \tempoMarkup "Allegro"
  a'32^\partVi cis16. h32 d16. cis32 e16.
  d32 fis16. cis32 a16. h32 gis16.
  a32 cis16. h32 d16. cis32 e16.
  d32 fis16. cis32 a16. h32 gis16.
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
