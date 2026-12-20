\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    \partial 2 r8^\part "Haman" f, b16. b32 b16 d
    a8 a r a c c c16 c es d
    b8 b r16 b b d f8 d f es
    c c r g b16 b b b d8 b
    g b b16 b es b c8 c r c
  }
}

SoliLyrics = \lyricmode {
  Groß -- mäch -- tig -- ſter Be --
  herr -- ſcher! Du ſolſt hin -- führ mit Er -- ben
  pran -- gen, ſo vill der Stern am Him -- mel
  fan -- gen, dein Ma -- je -- stæt mus wie die
  Sonn in mit -- te de -- rer ſte -- hen, die
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    \partial 2 b2 c1
    d2 h!
    c d
    es4 g as2
  }
}

BassFigures = \figuremode {
  r2 <6 _->1
  <6->2 <5>
  <_-> <6->
  r4 <6->2.
}

\score {
  <<
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "soli"
        \new Voice = "Soli" { \dynamicUp \Soli }
      }
      \new Lyrics \lyricsto Soli \SoliLyrics
    >>
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
}
