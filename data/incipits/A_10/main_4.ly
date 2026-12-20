\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Esther" g' h c d d f e
  c c8*1/2\( \clef tenor c,\)^\part "Mardocheus" c8 e e h d e
  c c \clef soprano r8^\part "Esther" e' e a, g16 g b a
}

text = \lyricmode {
  Ge -- treu -- er Bru -- der mei -- nes
  Vat -- ters! Ge -- lieb -- te Toch -- ter mei -- nes
  Bru -- ders! Wie lang wird uns noch Gott "be -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
