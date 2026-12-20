\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Theres" c c16 c a c es8 es r c
    c c es d b b16 b b b d b
    g8 g16 g c c c g a8 a16 \fC a^\part "Bigthan" d d c d
    b8 b r16 b d b g8. g16 g g c g
  }
}

SoliLyrics = \lyricmode {
  Der Kö -- nig ſcheint ver -- wür -- ret, man
  kan auß den Ge -- bär -- then die in -- ne -- re Be --
  ſchwär -- den muth -- maſ -- ſent -- lich er -- khen -- nen. Ja ja wie man ver --
  ſpüh -- ret ich glaub und halt für -- wahr Er wird ſich
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    f2-\markup \remark "staccato" fis~
    fis g
    es d
    d e
  }
}

BassFigures = \figuremode {
  r2 <7- 5>
  r <_->
  <7>4 <6> <_+>2
  <6- _!> <6>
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
