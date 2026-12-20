\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r4^\part "Assverus" f,8 f16 g a8 e g a
    f f r d fis16 fis fis fis g8 a
    b b r g g8. g16 g b! a e
    f8 f r d f f a f
  }
}

SoliLyrics = \lyricmode {
  Ge -- he nur hin du ſtol -- tze
  Vas -- thi! und lehr -- ne nun mit bütt -- ren
  Thrä -- nen dein Un -- ge -- hor -- ſam recht er --
  khen -- nen. Du würſt mit Kö -- "nigs -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    f2 cis
    d c
    cis1
    d2 a
  }
}

BassFigures = \figuremode {
  r1
  r2 <4\+ 2>
  <7- 5>1
  r2 <6>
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
