\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key f \major \time 4/8 \tempoMarkup "Allegro"
  f8.^\partVi e32 f a8. g32 a
  c8[ f a c] \gotoBar "29"
  \clef tenor \autoBeamOff f,,,4.^\part "Haman" \tuplet 3/2 8 { a16[ g f] }
  c'4. \tuplet 3/2 8 { e16[ d c] }
  f4 f,
}

text = \lyricmode {
  \skips 10
  Jam -- mer,
  E -- lend,
  Noth zeigt
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
