\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r4^\part "Assverus" a8 fis h8. fis16 fis8 g
    a a c h g r16 g g g g h
    g8 g16 d d e f e e8 e h'16 h h c
    a4 r16 a gis a a8. e16 e4
  }
}

SoliLyrics = \lyricmode {
  Wie was ſe -- he ich ein
  Wun -- der von Ge -- ſtalt, die hat mich ü -- ber --
  wun -- den, mein Hertz ſo feſt ge -- bun -- den, di -- ſe iſt al --
  lein, die mei -- nem Aug ge -- fallt.
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    fis2 dis~
    dis e
    h gis
    a4 d e e,
  }
}

BassFigures = \figuremode {
  <6>2 <6>
  <5>1
  <6>2 <6>
  r <4>4 <_+>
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
