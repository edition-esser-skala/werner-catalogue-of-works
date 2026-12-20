\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Theres" c c16 c a c es8 es r c
  c c es d b b16 b b b d b
  g8 g16 g c c c g a8 a16 \fC a^\part "Bigthan" d d c d
}

text = \lyricmode {
    Der Kö -- nig ſcheint ver -- wür -- ret, man
  kan auß den Ge -- bär -- then die in -- ne -- re Be --
  ſchwär -- den muth -- maſ -- ſent -- lich er -- khen -- nen. Ja ja wie man "ver -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
