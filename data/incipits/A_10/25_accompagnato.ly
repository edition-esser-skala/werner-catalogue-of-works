\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    e'2-\markup \remark "stendato, con sordino" d
    c h4 r
    r2-\senzaSord r8 d g h
    c4 c,2 h4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    g'2-\markup \remark "stendato, con sordino" gis
    a g4 r
    r2-\senzaSord r8 h d g
    g,4 e' a, d
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    h2-\markup \remark "stendato, con sordino" h
    fis' h,4 r
    r2-\senzaSord r8 g h g
    e'4 r f2
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r4^\markup \remark "lamentuoso"^\part "Mardocheus" h gis8 h d c
    a a c16 c c h g8 g8*1/2\( \clef soprano h'\)^\markup \remark "ardito"^\part "Esther" h16 h h e
    d8 a c16 e d a h8 h r4
    \clef tenor r8^\part "Mardocheus" c, c16 c d e f8 d h16 h d f,
  }
}

SoliLyrics = \lyricmode {
  Ô Weh und A -- ber --
  weh! wie würd es uns er -- ge -- hen? Wo -- hin zihlt dei -- ne
  Traur, wie mus ich diß ver -- ſte -- hen?
  Ha -- man der Ju -- den -- feund hat dei -- nen Herrn "be -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    e2\p^\markup \remark "stendato" f
    dis e4 r
    fis r g r
    e r d2
  }
}

BassFigures = \figuremode {
  r2 <6 4 2\+>
  <7 5>1
  <6>
  q2 <7>4 <6>
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff \with { \smallGroupDistance } <<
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
      \new Staff {
        \set Staff.instrumentName = "vla"
        \Viola
      }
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
