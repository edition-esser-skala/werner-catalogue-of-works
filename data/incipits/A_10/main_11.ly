\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Mardocheus" c c e h8. h16 h8 c
  d d e f e8. e16 e8 e
  c c c h d4 \clef soprano r8^\part "Esther" h'
}

text = \lyricmode {
  Ge -- lieb -- te Es -- ther mein! Nun
  leg bey -- ſeit die Trau -- rig -- keit und
  ſey -- e wohl ge -- tröſt. Diß
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
