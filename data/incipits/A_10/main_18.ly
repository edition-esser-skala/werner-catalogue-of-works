\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key f \major \time 4/4 \tempoMarkup "Andante"
  f'8.^\partVii e32 d c8. b32 a g8 c,~ c16 b' a g
  \fC f'8.^\partVi e32 d c8. b32 a g8 c,~ c16 b' \gotoBar "8"
    \clef tenor \autoBeamOff a,16[^\part "Bigthan" b]
  c8 c \tuplet 3/2 8 { c16[ d e] e[ d c] } f8 f, r c'
}

text = \lyricmode {
  \skips 20
  Wan
  Gnad und Huld ver -- ſcher -- zet, ſtelt
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
