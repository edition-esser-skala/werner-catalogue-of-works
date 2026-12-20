\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key b \major \time 4/8 \tempoMarkup "Spiritoso"
  \partial 8 f8^\partVi \sbOn b32 d16. \tuplet 3/2 8 { d16\trill c d } b32 f'16. \tuplet 3/2 8 { f16\trill es f }
  b,32 b'16. \tuplet 3/2 8 { b16\trill a b } \gotoBar "14"
    \clef tenor \autoBeamOff r8^\part "Haman" f,,
  b d \tuplet 3/2 8 { f16[ es d] es[ d c] }
  b4 r8 b
}

text = \lyricmode {
  \skips 16
  Die
  Eh -- re iſt ein
  Schatz "wor -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
