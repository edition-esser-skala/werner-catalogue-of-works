\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Esther" g' h c d d f e
    c c8*1/2\( \clef tenor c,\)^\part "Mardocheus" c8 e e h d e
    c c \clef soprano r8^\part "Esther" e' e a, g16 g b a
    f8 f r d' c16 g g b d8 c
  }
}

SoliLyrics = \lyricmode {
  Ge -- treu -- er Bru -- der mei -- nes
  Vat -- ters! Ge -- lieb -- te Toch -- ter mei -- nes
  Bru -- ders! Wie lang wird uns noch Gott be --
  ſchwä -- ren, daß wir in di -- ſer Hey -- den
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    h!2~ h
    e gis
    a cis,
    d e
  }
}

BassFigures = \figuremode {
  <6>2 <5>
  <6> q
  r q
  r <6>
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
