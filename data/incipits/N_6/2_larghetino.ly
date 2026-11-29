\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \minor \time 3/4 \tempoMarkup "Larghetino"
      \once \override Staff.TimeSignature.style = #'single-number
    a'8.[ e'16( d8.) c16( h8.) a16](
    gis32)( a h8.) e,4 dis8( a')
    gis32( a h8.) e,4 dis8(\p a')
    gis32( a h8.) e,4 r8 g32(\ff f e d)
    e16( c') g'8~ g c,( h) f'
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \minor \time 3/4 \tempoMarkup "Larghetino"
      \once \override Staff.TimeSignature.style = #'single-number
    a'8.[ e'16( d8.) c16( h8.) a16](
    gis32)( a h8.) e,4 dis8( a')
    gis32( a h8.) e,4 dis8(\p a')
    gis32( a h8.) e,4 r8 g32(\ff f e d)
    c8 e'4 e,8( d) d'
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \minor \time 3/4 \tempoMarkup "Larghetino"
      \once \override Staff.TimeSignature.style = #'single-number
    c4 r f8( d)
    h4 gis a
    h gis a\p
    h gis r8 g'32(\ff f e d)
    c4 r h
  }
}

Organo = {
  \relative c {
    \clef bass
    \key a \minor \time 3/4 \tempoMarkup "Larghetino"
      \once \override Staff.TimeSignature.style = #'single-number
    a4 r d
    e2 fis4
    e2 fis4\p
    e2 r8 g32(\ff f e d)
    c4 r g'
  }
}

BassFigures = \figuremode {
  r2 <6>4
  <_+>2 <6\\>4
  <_+>2 <6\\>4
  <_+>2.
  r
}

\score {
  <<
    \new StaffGroup \with { \smallGroupDistance } <<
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
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "org" "b" }
        \Organo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
