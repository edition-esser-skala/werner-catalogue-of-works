\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Bigthan" c c16 c f c a8 a a16 b c d
    b8 b r d d g, h d
    es4 r8 c as4 r16 c h! c
    c8 g r4 \fC r8^\part "Theres" h h16 h e h
  }
}

SoliLyrics = \lyricmode {
  Wan ich des Kö -- nigs Worth auf -- merkh -- ſam will be --
  den -- ckhen, ſo me -- chte ſich mein
  Seel in Leib zu Tod -- te
  krän -- ckhen. Es iſt mit uns "ver -"
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    f2-\markup \remark "staccato" fis
    d h!
    c f4 fis
    g g, gis'2
  }
}

BassFigures = \figuremode {
  r2 <6>
  <6-> <6>
  <_-> q4 <7- 5>
  <4>4 <_!> <6>2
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
