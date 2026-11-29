\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key a \major \time 4/4 \tempoMarkup "Larghetto"
  a4~^\partVi a16 cis h d cis e d fis h, d cis h
  a4~ a16 cis h d cis e d fis h, d cis h
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
}
