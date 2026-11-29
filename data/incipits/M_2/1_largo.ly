\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 3/4 \tempoMarkup "Largo e cantabile"
    f'8( b) d,( es) es8.\trill d32( es)
    f8( b,) b'2~
    b8 c16 b b32( a16.) a32( g16.) g32( f16.) f32( es16.)
    es8( d) b'4 g8( f)
    e( f) g( c,) as'4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 3/4 \tempoMarkup "Largo e cantabile"
    d'8. c16 b4 a8( c)
    b4 d2
    c4~ c8( b) c4
    f, d' b8( a)
    g4 e' f
  }
}

Organo = {
  \relative c {
    \clef bass
    \key b \major \time 3/4 \tempoMarkup "Largo e cantabile"
    b2 c4
    d2 g4
    es f a,
    b g2
    c4 c' f,
  }
}

BassFigures = \figuremode {
  r2 <6>4
  q2.
  <6 5>2 <6>8 <5>
  <4> <3> r2
  <_!>2 <_->4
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
}
