\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Haman" g h16 h d h g8 g c16 c e c
    a8. a16 a8 cis e a, a h
    g g g16 g h a fis8 fis r d'
    e4 r16 c c h g8 g r4
  }
}

SoliLyrics = \lyricmode {
  Nun end -- lich komt die Zeit, die längſt ge -- wünsch -- te
  Gle -- gen -- heit, daß ich an mei -- nen
  Feund ſambt ſei -- nen Bunds -- ge -- noſ -- ſen mich
  khün und weid -- lich rä -- che.
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    h2 e
    cis1
    cis2 c4 h
    c2 d4 a
  }
}

BassFigures = \figuremode {
  <6>2 q
  q1
  <5>2 <4\+ 2>4 <6>
  r2 <4>4 <6\\>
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
