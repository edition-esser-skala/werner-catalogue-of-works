\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key a \major \time 4/4 \tempoMarkup "Largo"
  \partial 8 e'8^\part "vl solo" cis32 h a8 cis'16 h32 e,16. gis32 d16. \sbOn cis32 h a16 e16 cis a16. e''32 e16. d64 e \gotoBar "5"
  \clef soprano \autoBeamOff e4~^\part "Esther" e32[ h16.] cis32[ gis16.] a16[ gis] a4.
}

text = \lyricmode {
  \skips 19
  La -- ſter -- le -- ben
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
