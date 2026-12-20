\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key g \major \time 12/8 \tempoMarkup "Vivace"
  g'16^\partVi a h a g8 d'16 e fis e d8 g16 a h a g8 d' h g
  e c a \gotoBar "10"
    \clef tenor \autoBeamOff r8^\part "Haman" r g,16[ a] h4. d8[ cis] d
    g4. g,4 g'8 \appoggiatura { fis16[ e] } d4 \appoggiatura { c16[ d] } e8 \appoggiatura { d16[ c] } h4 \appoggiatura { a16[ h] } c8
}

text = \lyricmode {
  \skips 21
  Be -- ley -- dig -- te
  Hoch -- heit ge -- züh -- met ſich zu
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
