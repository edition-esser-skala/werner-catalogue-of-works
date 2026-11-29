\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    a'32( cis16.) h32( d16.) cis32( e16.)
    d32( fis16.) cis32( a16.) h32( gis16.)
    a32( cis16.) h32( d16.) cis32( e16.)
    d32( fis16.) cis32( a16.) h32( gis16.)
    \sbOn a32( h cis d) e16-! e-! e8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    a'32( cis16.) h32( d16.) cis32( e16.)
    d32( fis16.) cis32( a16.) h32( gis16.)
    a32( cis16.) h32( d16.) cis32( e16.)
    d32( fis16.) cis32( a16.) h32( gis16.)
    a8 r r
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    cis8 e4
    fis8 e gis,
    a32( cis16.) h32( d16.) cis32( e16.)
    d32( fis16.) cis32( a16.) h32( gis16.)
    a16( a') h8 gis
  }
}

Organo = {
  \relative c {
    \clef bass
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    a'8 gis a
    d, e e,
    << { a' gis a } \\ { a, } >>
    d8 e4
    a8 gis e
  }
}

BassFigures = \figuremode {
  r4.
  r8 <6 4> <5 _+>
  r4.
  r8 <6 4> <5 _+>
  r4.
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
}
