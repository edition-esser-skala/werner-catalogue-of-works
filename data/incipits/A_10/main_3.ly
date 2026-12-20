\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \twofourtime \key f \major \time 2/4 \tempoMarkup "Molto andante"
  f'16.^\partVi c32 c8~ c16 g'32 a b a g16
  a16. f,32 f8\trill r16 f'32 g a b c16 \gotoBar "10"
  \clef bass \autoBeamOff f,,,4.^\part "Assverus" a8
  c c, g' \tuplet 3/2 8 { a16([ b c)] }
  b2\trill
  a4 a8 h
}

text = \lyricmode {
  \skips 16
  Gleich wie
  ho -- he Klip -- pen
  pran --
  gen, da ſie
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
