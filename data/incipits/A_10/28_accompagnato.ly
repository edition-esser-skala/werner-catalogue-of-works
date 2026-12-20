\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    \mvTr g'2\p-\markup \remark "stendato, con sordino" c
    h c
    e d
    c h4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    \mvTr e2\p-\markup \remark "stendato, con sordino" g
    f g
    a1~
    a2 g4 r
  }
}

Soli = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\markup \remark "lamentabile"^\part "Esther" g' c g e8. e16 e8 c'
    h d f e c4 r8 e
    a, a e g f8. f16 f8 a
    c c c h g4 \clef bass r8^\part "Assverus" g,16 h
  }
}

SoliLyrics = \lyricmode {
  Ô Herr, Gott Is -- ra -- el! nun
  ſtär -- ckhe dei -- ne Magd, daß
  ſie nit werd mit Angſt be -- ſchwährt er --
  ſchro -- ckhen und ver -- zagt. Wie was
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    c1-\markup \remark "stendato"
    d2 e
    cis d
    dis e4 h-\markup \remark "staccato"
  }
}

BassFigures = \figuremode {
  r1
  <6>2 q
  q1
  <7 5>2. <6>4
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff <<
        \set GrandStaff.instrumentName = "vl"
        \new Staff {
          \set Staff.instrumentName = "1"
          \ViolinoI
        }
        \new Staff {
          \set Staff.instrumentName = "2"
          \ViolinoII
        }
      >>
    >>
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
