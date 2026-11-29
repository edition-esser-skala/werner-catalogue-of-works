\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key b \major \time 3/4 \tempoMarkup "Largo e cantabile"
  f'8^\partVi b d, es es8. d32 es
  f8 b, b'2~
  b8 c16 b b32 a16. a32 g16. g32 f16. f32 es16.
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
