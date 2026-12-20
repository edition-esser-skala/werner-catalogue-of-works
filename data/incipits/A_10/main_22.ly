\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Esther" g' c16 c d e h8 h d16 d d e
  f8. f16 f8 d h g d' f,
  e8. e16 e8 g fis a c h
}

text = \lyricmode {
  Durch -- lauch -- tig -- ſter Ge -- mahl, ich mus dir ei -- ne
  groſ -- ſe Sach, die vol -- ler Boß -- heit,
  Liſt und Rach, an -- je -- zo gleich "ent -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
