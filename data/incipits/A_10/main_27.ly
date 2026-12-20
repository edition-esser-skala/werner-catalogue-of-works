\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Haman" b d16 d f d h8 h16 h h c d e
  c8 c r g c c e c
  a8. a16 a8 f' d r r16 b b a
}

text = \lyricmode {
  Nun iſt der Stoltz ge -- ro -- chen den Mar -- do -- che -- us
  zeig -- te, da Er vor mei -- nen
  An -- ge -- ſicht ſich nicht zur Er -- de
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
