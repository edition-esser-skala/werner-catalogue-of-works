\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key b \major \time 4/4 \tempoMarkup "Allegretto"
  f'8.^\partVi e32 f d8 g e16 c es8 c16 a f'8
  d16 b g'8~ g16 c, f8 d8. c32 d e8. d32 e
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
