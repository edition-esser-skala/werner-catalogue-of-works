\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Haman" a a16 a d a b8 b16 b b b d b g8. g16 g8 c
    a c b \tuplet 3/2 8 { es16[ d c] } b8.[ c16] c4\trill
    b \clef bass f16^\part "Assverus" f b f d8 d g16 d f g
    es8 es r g f b b, as'
  }
}

SoliLyrics = \lyricmode {
  Mein Her -- ſcher ſol -- le
  le -- ben, die Göt -- ter müeſ -- ſten oh -- ne Zahl die
  Jah -- re hier -- zue ge -- _
  ben. Ha -- man ſa -- ge an! wie ſoll man di -- ſen
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    \partial 2 d2 d es~
    es4 d8 es f4 f,
    b2 h
    c d
  }
}

BassFigures = \figuremode {
  <_+>2 <6- 3>1
  <4 2>2 <4>4 <3>
  r2 <6>
  <_-> <6->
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
