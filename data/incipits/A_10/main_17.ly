\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
  r8^\part "Bigthan" c c16 c f c a8 a a16 b c d
  b8 b r d d g, h d
  es4 r8 c as4 r16 c h! c
}

text = \lyricmode {
  Wan ich des Kö -- nigs Worth auf -- merkh -- ſam will be --
  den -- ckhen, ſo me -- chte ſich mein
  Seel in Leib zu Tod -- te krän -- ckhen. Es iſt mit uns "ver -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
