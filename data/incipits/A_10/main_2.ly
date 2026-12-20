\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef bass
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r4^\part "Assverus" f,8 f16 g a8 e g a
  f f r d fis16 fis fis fis g8 a
  b b r g g8. g16 g b! a e
}

text = \lyricmode {
  Ge -- he nur hin du ſtol -- tze
  Vas -- thi! und lehr -- ne nun mit bütt -- ren
  Thrä -- nen dein Un -- ge -- hor -- ſam recht "er -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
