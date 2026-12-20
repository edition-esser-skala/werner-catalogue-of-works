\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Haman" c c16 c f c b8 b b16 b b d
  a8 a r a cis cis d e
  g, g16 g g g g a b8 b16 g e' cis b! a
}

text = \lyricmode {
  Der mei -- ſten Men -- ſchen Arth iſt gmei -- nig -- lich be --
  ſtel -- let, daß ſie mit vol -- len
  Hauf -- fen in ihr ſelbſt eig -- nes Un -- glickh mit ſchnel -- len Füeſ -- ſen
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
