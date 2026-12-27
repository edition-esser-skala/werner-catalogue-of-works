\version "2.24.2"
\include "header.ly"

Soprano = {
  \relative c' {
    \clef soprano
    \key g \minor \time 4/2 \tempoTitleMarkup "Pars prima" "Molto tarde"
      \set Staff.timeSignature = 2/2
    d'\breve~
    d1 cis
    d\breve \bar "||"
    es!1. es2
    d d1 c2
    b c b1~
    b4 a b2 a1  \bar "||"
  }
}

SopranoLyrics = \lyricmode {
  Ec --
  _
  ce!
  Quo -- mo --
  do mo -- ri --
  tur __ _ iu --
  _ _ stus.
}

Alto = {
  \relative c' {
    \clef alto
    \key g \minor \time 4/2 \tempoTitleMarkup "Pars prima" "Molto tarde"
      \set Staff.timeSignature = 2/2
    f1 g
    g2 b1 a4 g
    fis\breve \bar "||"
    g1. g2
    g b1 a2
    g a1 g2~
    g4 fis g2 fis1 \bar "||"
  }
}

AltoLyrics = \lyricmode {
  Ec -- ce
  ec -- _ _ _
  ce!
  Quo -- mo --
  do mo -- ri --
  tur iu -- _
  _ _ stus.
}

Tenore = {
  \relative c' {
    \clef tenor
    \key g \minor \time 4/2 \tempoTitleMarkup "Pars prima" "Molto tarde"
      \set Staff.timeSignature = 2/2
    b1 b
    b2 g1 fis4 g
    a\breve \bar "||"
    c1. c2
    b1 d2. d4
    d1 d2 es
    e1 a, \bar "||"
  }
}

TenoreLyrics = \lyricmode {
  Ec -- ce
  ec -- _ _ _
  ce!
  Quo -- mo --
  do mo -- ri --
  tur iu -- stus,
  iu -- stus.
}

Basso = {
  \relative c {
    \clef bass
    \key g \minor \time 4/2 \tempoTitleMarkup "Pars prima" "Molto tarde"
      \set Staff.timeSignature = 2/2
    b'1 g
    es\breve
    d \bar "||"
    c1. c2
    g'1 fis
    g2 fis g es!
    cis1 d \bar "||"
  }
}

BassoLyrics = \lyricmode {
  Ec -- ce
  ec --
  ce!
  Quo -- mo --
  do mo --
  ri -- tur iu -- _
  _ stus.
}

\score {
  <<
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "S"
        \new Voice = "Soprano" { \dynamicUp \Soprano }
      }
      \new Lyrics \lyricsto Soprano \SopranoLyrics

      \new Staff {
        \set Staff.instrumentName = "A"
        \new Voice = "Alto" { \dynamicUp \Alto }
      }
      \new Lyrics \lyricsto Alto \AltoLyrics

      \new Staff {
        \set Staff.instrumentName = "T"
        \new Voice = "Tenore" { \dynamicUp \Tenore }
      }
      \new Lyrics \lyricsto Tenore \TenoreLyrics

      \new Staff {
        \set Staff.instrumentName = "B"
        \new Voice = "Basso" { \dynamicUp \Basso }
      }
      \new Lyrics \lyricsto Basso \BassoLyrics
    >>
  >>
}
