\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Haman" c c16 c a c g8 c e16 e d c
    f8 f, r16 f a b c8. c16 c8 d
    es es es d b b r g
    b b d b g g16 g g g b! a
  }
}

SoliLyrics = \lyricmode {
  Die Klueg -- heit iſt der Weg zu ho -- hen Eh -- ren --
  po -- ſten, wer di -- ſe ſu -- chen will mus
  bütt -- re Pil -- len ko -- ſten, Er
  muß in al -- len Din -- gen ſich ſtel -- len und "ver -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    f2-\markup \remark "staccato" e
    d a
    fis g
    d' e!4 cis
  }
}

BassFigures = \figuremode {
  r2 <6>
  r q
  <7- 5> <_->
  <6- [_!]> <6>4 <6 5>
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
