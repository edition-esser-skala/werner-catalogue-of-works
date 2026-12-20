\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\markup \remark "ardito" ^\part "Haman" d d16 d a c h8 h16 h dis dis fis a,
    g8 g r h d8. d16 f8 e
    c c r16 c e c a8 g h a
    fis a h16 h cis d d8 a r4
  }
}

SoliLyrics = \lyricmode {
  Groß -- mäch -- tig -- ſter Ge -- büe -- ther, durch dei -- ne ho -- he
  Weiß -- heit und weld -- be -- khand -- te
  Klueg -- heit ziech -- ſtu an dich an -- müe -- thig --
  lich der Un -- ter -- than Ge -- müe -- ther,
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    fis2 dis
    e h
    e cis
    d4 g a a,
  }
}

BassFigures = \figuremode {
  <6>2 <6>
  r <6>
  <6> q
  <_+> <4>4 <_+>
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
