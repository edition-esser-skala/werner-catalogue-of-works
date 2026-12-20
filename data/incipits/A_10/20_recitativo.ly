\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Haman" c c16 c f c b8 b b16 b b d
    a8 a r a cis cis d e
    g, g16 g g g g a b8 b16 g e' cis b! a
    f8 f r4 r8 f b16 b c d
  }
}

SoliLyrics = \lyricmode {
  Der mei -- ſten Men -- ſchen Arth iſt gmei -- nig -- lich be --
  ſtel -- let, daß ſie mit vol -- len
  Hauf -- fen in ihr ſelbſt eig -- nes Un -- glickh mit ſchnel -- len Füeſ -- ſen
  lauf -- fen. Ein ſolch ver -- ſtockh -- ter
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    f2 d
    cis1
    cis2 cis
    d32 d' c! b a g f e d8 f b,2
  }
}

BassFigures = \figuremode {
  r2 <6->
  <6>1
  <5>2 <7- 5>
  r4 <6[-]>2.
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
