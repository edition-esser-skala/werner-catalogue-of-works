\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Esther" g' c g e8. e16 e8 c'
  h d f e c4 r8 e
  a, a e g f8. f16 f8 a
}

text = \lyricmode {
  Ô Herr, Gott Is -- ra -- el! nun
  ſtär -- ckhe dei -- ne Magd, daß
  ſie nit werd mit Angſt be -- ſchwährt "er -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
