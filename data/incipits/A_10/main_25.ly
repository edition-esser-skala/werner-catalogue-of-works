\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r4^\part "Mardocheus" h gis8 h d c
  a a c16 c c h g8 g8*1/2\( \clef soprano h'\)^\part "Esther" h16 h h e
  d8 a c16 e d a h8 h r4
}

text = \lyricmode {
  Ô Weh und A -- ber --
  weh! wie würd es uns er -- ge -- hen? Wo -- hin zihlt dei -- ne
  Traur, wie mus ich diß ver -- ſte -- hen?
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
