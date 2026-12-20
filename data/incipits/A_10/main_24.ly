\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Haman" g h16 h d h g8 g c16 c e c
  a8. a16 a8 cis e a, a h
  g g g16 g h a fis8 fis r d'
}

text = \lyricmode {
  Nun end -- lich komt die Zeit, die längſt ge -- wünsch -- te
  Gle -- gen -- heit, daß ich an mei -- nen
  Feund ſambt ſei -- nen Bunds -- ge -- noſ -- ſen mich
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
