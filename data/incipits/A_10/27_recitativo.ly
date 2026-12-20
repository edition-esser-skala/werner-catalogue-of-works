\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Haman" b d16 d f d h8 h16 h h c d e
    c8 c r g c c e c
    a8. a16 a8 f' d r r16 b b a
    f8 f r4 r8 a e'16 e e f
  }
}

SoliLyrics = \lyricmode {
  Nun iſt der Stoltz ge -- ro -- chen den Mar -- do -- che -- us
  zeig -- te, da Er vor mei -- nen
  An -- ge -- ſicht ſich nicht zur Er -- de
  neyg -- te. Der Stab iſt schon "ge -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    b2 g'
    e1
    f2 b
    c4 c, cis2
  }
}

BassFigures = \figuremode {
  r2 <_!>
  <6>1
  r
  <4>4 <3> <6>2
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
