\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Assverus" fis, h16 h fis a gis8 e gis16 gis a h
    a8 e16 fis g g h a fis!8 fis r d
    a'8. a16 a8 h c c16 a fis fis a fis
    dis8 fis a16 a a g e8 e r g
  }
}

SoliLyrics = \lyricmode {
  Weil dan daß gan -- tze Reich durch neu -- e Liebs -- ver --
  bünd -- nus ge -- wal -- tig un -- ter -- ſtü -- tzet, auch
  wi -- der die Ver -- derb -- nus und auß -- ge -- ſon’ -- ne
  Streich der Feun -- de wohl be -- ſchü -- tzet. So
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    dis2 e
    cis d
    fis~ fis~
    fis e
  }
}

BassFigures = \figuremode {
  <6>2 <_+>
  <6> <_+>
  <6> <7- 5>
  r1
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
