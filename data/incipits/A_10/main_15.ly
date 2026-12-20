\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key a \major \time 3/4 \tempoMarkup "Largo"
  a''4^\partVi e16[ cis8. d16 h8.]
  cis32\trill h cis8. a32\trill gis a8. e32\trill d e8. \gotoBar "17"
  \clef tenor \autoBeamOff a,4^\part "Theres" e'16[ cis8.] d16[ h8.]
  cis4 r r
}

text = \lyricmode {
  \skips 14
  Ein klu -- ger
  Mann
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
