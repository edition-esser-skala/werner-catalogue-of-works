\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    g''4\p r e16. c32 g'16. e32 c'8 c,
    r2 r8 e16. h32 gis8 e
    c4 r r h''
    r16 c-! g-! e-! c-! g-! e-! c-! a4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    d'4\p r c16. g32 e'16. c32 e8 e,
    r2 r8 h'16. gis32 e16. e'32 h16. g32
    e4 r r f'
    r16 c'-! g-! e-! c-! g-! e-! c-! a4 r
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    g'4\p r g r
    r2 gis4 r
    g r r d
    r8 g e c e4 r
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Mardocheus" g h16 c d e c8 c r e
    a, a f' a, h4 r
    r8 g c16 c d e h8 d f f,
    e8. e16 e4 r8 a a16 a a h
  }
}

SoliLyrics = \lyricmode {
  Glickh zue due Ed -- le Es -- ther zu
  dei -- nen ho -- hen Stand!
  Er -- ken -- neſt du nun -- mehr die groſ -- ſe
  Got -- tes -- hand wie ſie pflegt aus den
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    h2 c
    f e
    e d
    c cis~
  }
}

BassFigures = \figuremode {
  <6>1
  <7>4 <6> <_+>2
  <6 _!> <6>
  r q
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
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
