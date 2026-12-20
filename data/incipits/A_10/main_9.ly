\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Haman" c c16 c a c g8 c e16 e d c
  f8 f, r16 f a b c8. c16 c8 d
  es es es d b b r g
}

text = \lyricmode {
  Die Klueg -- heit iſt der Weg zu ho -- hen Eh -- ren --
  po -- ſten, wer di -- ſe ſu -- chen will mus
  bütt -- re Pil -- len ko -- ſten, Er
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
