\version "2.24.2"
\include "header.ly"

notes = \relative c {
  \clef bass
  \key g \major \time 3/4 \tempoMarkup "Tempo giusto"
    \once \override Staff.TimeSignature.style = #'single-number
  g'4^\part "bc" r8 g g, g'
  fis e16 fis d8 d' d, c' \gotoBar "7"
  \clef tenor \autoBeamOff r4^\part "Bigthan" h4. \tuplet 3/2 8 { h16[ a g] }
  d'4 r8 d16[ e] fis8 \tuplet 3/2 8 { fis16[ e d] }
}

text = \lyricmode {
  \skips 11
  Wan der
  Neyd daß Hert -- ze
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
