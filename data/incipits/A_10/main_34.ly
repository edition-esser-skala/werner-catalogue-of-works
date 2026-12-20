\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef bass
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Assverus" f, b16 b f g a8. a16 a8 c
  es, es es d b b r d
  g g a b f8. c16 c8 d
}

text = \lyricmode {
  Wol -- lan nun iſt dem Böß -- wicht ſchon ſein
  Un -- treu -- heit ver -- gol -- ten, ſo
  muß man die ver -- bott -- ne Griff mit
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
