\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r4^\part "Assverus" g16 g c g e8 e e16 f g a
    f8 f8*1/2\( \clef soprano c''\)^\part "Esther" c16 c f c d8 d a16 b c d
    b8 b16 b b b d b g8 g16 g g b! a b
    b8 f r4 r8 f b!16 b b c
  }
}

SoliLyrics = \lyricmode {
  Es -- ther mei -- ne Freud laß dich von mir um --
  fan -- gen! Nun wei -- chet al -- les Leyd, die -- weill mein Herr ſich
  zei -- get gantz wil -- lig und ge -- ney -- get nach ſei -- ner Magd Ver --
  lan -- gen. Al -- lein wie ich "ver -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    e2 cis
    a fis'
    g es
    f4 f, b2
  }
}

BassFigures = \figuremode {
  <6>2 q
  <6 _!> <6>
  <_->1
  <4>4 <3>2.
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
