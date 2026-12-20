\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef bass
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r4^\part "Assverus" g16 g c g e8 e e16 f g a
  f8 f8*1/2\( \clef soprano c''\)^\part "Esther" c16 c f c d8 d a16 b c d
  b8 b16 b b b d b g8 g16 g g b! a b
}

text = \lyricmode {
  Es -- ther mei -- ne Freud laß dich von mir um --
  fan -- gen! Nun wei -- chet al -- les Leyd, die -- weill mein Herr ſich
  zei -- get gantz wil -- lig und ge -- ney -- get nach ſei -- ner Magd "Ver -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
