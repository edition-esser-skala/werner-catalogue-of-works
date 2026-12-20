\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Esther" g' c16 c d e h8 h d16 d d e
    f8. f16 f8 d h g d' f,
    e8. e16 e8 g fis a c h
    h h16 \clef bass g,^\part "Assverus" g g a h h8 fis16 g a a h fis
  }
}

SoliLyrics = \lyricmode {
  Durch -- lauch -- tig -- ſter Ge -- mahl, ich mus dir ei -- ne
  groſ -- ſe Sach, die vol -- ler Boß -- heit,
  Liſt und Rach, an -- je -- zo gleich ent --
  deck -- hen! Wie -- ſo ge -- lieb -- te Es -- ther, ſag an und laß mich
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    c2 d
    h1
    c2 a
    g dis'
  }
}

BassFigures = \figuremode {
  r2 <6>
  <5>1
  r2 <6\\>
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
