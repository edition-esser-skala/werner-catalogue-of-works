\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Haman" d d16 d a c h8 h16 h dis dis fis a,
  g8 g r h d8. d16 f8 e
  c c r16 c e c a8 g h a
}

text = \lyricmode {
  Groß -- mäch -- tig -- ſter Ge -- büe -- ther, durch dei -- ne ho -- he
  Weiß -- heit und weld -- be -- khand -- te
  Klueg -- heit ziech -- ſtu an dich an -- müe -- "thig -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
