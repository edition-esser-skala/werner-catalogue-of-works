\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key d \major \time 1/2 \autoBeamOff \tempoMarkup "Andante assai"
  a'4.^\part "Esther" \tuplet 3/2 8 { g16[ a h] }
  h8[ a] r d
  cis16[ h] a4 g8
  g[ fis] r4
}

text = \lyricmode {
  Zwi -- ſchen
  Forcht und
  Hoff -- _ nung
  ſeyn
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
