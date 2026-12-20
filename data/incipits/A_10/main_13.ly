\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef bass
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r4^\part "Assverus" a8 fis h8. fis16 fis8 g
  a a c h g r16 g g g g h
  g8 g16 d d e f e e8 e h'16 h h c
}

text = \lyricmode {
  Wie was ſe -- he ich ein
  Wun -- der von Ge -- ſtalt, die hat mich ü -- ber --
  wun -- den, mein Hertz ſo feſt ge -- bun -- den, di -- ſe iſt "al -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
