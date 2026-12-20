\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  \partial 2 r8^\part "Haman" f, b16. b32 b16 d
  a8 a r a c c c16 c es d
  b8 b r16 b b d f8 d f es
}

text = \lyricmode {
  Groß -- mäch -- tig -- ſter Be --
  herr -- ſcher! Du ſolſt hin -- führ mit Er -- ben
  pran -- gen, ſo vill der Stern am Him -- mel
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
