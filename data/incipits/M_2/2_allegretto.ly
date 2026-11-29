\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Allegretto"
    f'8.\trill e32 f d8 g e16 c es8 c16 a f'8
    d16 b g'8~ g16 c, f8 d8.\trill c32 d e8.\trill d32 e
    f8 a,16 c f8 \tuplet 3/2 8 { d16\trill c d } g8 \tuplet 3/2 8 { c,16\trill b c } es8 d16 c
    d8 b'~ b16 f es d c8 f d16 b g'8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Allegretto"
    R1
    b'8.\trill a32 b a8 d h16 g b8 g16 e c'8
    a16 f c'8~ c16 f, b8 g8.\trill f32( g) a8.\trill g32 a
    b8. d16 f d c b a8 c16 a f d' b g~
  }
}

Organo = {
  \relative c {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Allegretto"
    f''8.\trill e32 f d8 g e16 c es8 c16 a f'8
    << {
      d g~ g16 c, f8 d8.\trill c32 d e8.\trill d32 e
    } \\ {
      b8.\trill a32 b a8 d h16 g b8 g16 e c'8
    } >>
    \clef bass f,,8.\trill e32 f d8 g e!16 c es8 c f
    d16 b g'8 d es f16 f, a8 b g
  }
}

BassFigures = \figuremode {
  r1
  r
  r4 <7> <6> q
  r <6>8 q r2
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
        \set Staff.instrumentName = \markup \center-column { "org" "b" }
        \Organo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
