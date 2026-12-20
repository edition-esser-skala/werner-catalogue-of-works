\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Mardocheus" g h16 c d e c8 c r e
  a, a f' a, h4 r
  r8 g c16 c d e h8 d f f,
}

text = \lyricmode {
  Glickh zue due Ed -- le Es -- ther zu
  dei -- nen ho -- hen Stand!
  Er -- ken -- neſt du nun -- mehr die groſ -- ſe
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
