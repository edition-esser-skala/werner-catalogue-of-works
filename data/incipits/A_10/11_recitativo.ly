\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Mardocheus" c c e h8. h16 h8 c
    d d e f e8. e16 e8 e
    c c c h d4 \clef soprano r8^\part "Esther" h'
    h fis a h g g g a
  }
}

SoliLyrics = \lyricmode {
  Ge -- lieb -- te Es -- ther mein! Nun
  leg bey -- ſeit die Trau -- rig -- keit und
  ſey -- e wohl ge -- tröſt. Diß
  kan ſo leicht nit ſeyn, es wer -- de
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    e2 d
    h c
    a g
    dis' e
  }
}

BassFigures = \figuremode {
  <6>2 q
  q1
  <6\\>
  <6>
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
