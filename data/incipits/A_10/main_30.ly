\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Mardocheus" a a16 a d fis, g8 g r cis
  e a, cis a fis fis r fis
  ais8. ais16 h8 cis d4 r8 fis
}

text = \lyricmode {
  Ô daß ich dich nur kön -- te mit
  mei -- ner Freun -- din ſprä -- chen! Es
  möcht ſich ja mein Hertz in
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
