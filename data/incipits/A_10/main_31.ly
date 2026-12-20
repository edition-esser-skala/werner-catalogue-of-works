\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  \partial 2 r8^\part "Haman" a a16 a d a b8 b16 b b b d b g8. g16 g8 c
  a c b \tuplet 3/2 8 { es16[ d c] } b8.[ c16] c4
}

text = \lyricmode {
  Mein Her -- ſcher ſol -- le
  le -- ben, die Göt -- ter müeſ -- ſten oh -- ne Zahl die
  Jah -- re hier -- zue ge \hy
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
