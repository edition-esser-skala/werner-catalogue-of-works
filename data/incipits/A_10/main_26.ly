\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \twofourtime \key d \minor \time 2/4 \tempoMarkup "[no tempo]"
  \partial 8 a'8^\partVi a b r a
  a b r \gotoBar "16" \clef tenor \autoBeamOff a,^\part "Mardocheus"
  a[ b] r a
  a[ b] r a
  d16[ cis] d4 d8
  d\trill cis r d
}

text = \lyricmode {
  \skips 6
  Wer
  nur auf
  Gott, auf
  Gott _ ver --
  trau -- et,
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
