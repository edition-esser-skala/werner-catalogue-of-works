\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Assverus" f, b16 b f g a8. a16 a8 c
    es, es es d b b r d
    g g a b f8. c16 c8 d
    es8. g16 f8 c d d r d
  }
}

SoliLyrics = \lyricmode {
  Wol -- lan nun iſt dem Böß -- wicht ſchon ſein
  Un -- treu -- heit ver -- gol -- ten, ſo
  muß man die ver -- bott -- ne Griff mit
  grech -- ter Rach be -- ſol -- den: "Hin -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    b2 fis'
    fis g
    g, a
    a b
  }
}

BassFigures = \figuremode {
  r2 <6>
  <7-> <_->
  r <6>
  <5->1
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
