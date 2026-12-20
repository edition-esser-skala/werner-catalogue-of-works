\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef bass
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Assverus" fis, h16 h fis a gis8 e gis16 gis a h
  a8 e16 fis g g h a fis!8 fis r d
  a'8. a16 a8 h c c16 a fis fis a fis
}

text = \lyricmode {
  Weil dan daß gan -- tze Reich durch neu -- e Liebs -- ver --
  bünd -- nus ge -- wal -- tig un -- ter -- ſtü -- tzet, auch
  wi -- der die Ver -- derb -- nus und auß -- ge -- ſon’ -- ne
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
