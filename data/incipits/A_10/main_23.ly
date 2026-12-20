\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key d \major \time 4/4 \tempoMarkup "Vivace"
  d'8^\partVii d,16 e fis g a8 h cis d fis, \gotoBar "12"
  \clef bass \autoBeamOff a,4.^\part "Assverus" h16[ cis] d4 d,
  g16[ a h8] a[ g] fis4 r
}

text = \lyricmode {
  \skips 10
  Ce -- der -- bau -- me %12
  ob ſie ſchon
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
