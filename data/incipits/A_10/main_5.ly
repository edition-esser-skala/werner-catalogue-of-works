\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key c \major \time 4/4 \tempoMarkup "Vivace"
  c'8.^\partVii c16 d e f8~ f e a, d
  g, c4 h8 \gotoBar "10"
    \clef tenor \autoBeamOff c,4^\part "Mardocheus" d16[ e] f8~
  f e a, d g, c c h
}

text = \lyricmode {
  \skips 11
  Wer ſich in __
  Ge -- dult nit weiß -- lich ſchick -- hen
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
