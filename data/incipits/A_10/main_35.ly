\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Largo"
  c'4^\partSc f4. e8 g g
  c,4 f e r8 c
  c c d d cis e d c
}

text = \lyricmode {
  Ô himm -- li -- ſcher Aſs --
  ve -- _ re! be --
  ſchü -- tze dei -- ne Brauth, be -- ſchü -- tze
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
