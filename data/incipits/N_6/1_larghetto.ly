\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Larghetto"
    a4~\p a16( cis) h( d) cis( e) d( fis) h,( d) cis( h)
    a4~ a16( cis) h( d) cis( e) d( fis) h,( d) cis( h)
    a( a') e( fis) d( fis) e( d) cis( a') e( fis) d( fis) e( d)
    cis8 e'\f e8.\trill d32 cis h16( e) d( h) cis( a) gis( h)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Larghetto"
    a16\p h cis8~ cis16( e) d( fis) e8 fis4 gis8
    a8 cis,~ cis16( e) d( fis) e8 fis4 gis8
    a( cis,) h([ gis')] a( cis,) h([ gis')]
    a cis\f cis8.\trill h32 a gis16( e) h'( gis) a( cis,) h( e)
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 4/4 \tempoMarkup "Larghetto"
    e4.\p d8 cis( d) h([ cis)]
    a16( cis) e4 d8 cis([ d)] h([ cis)]
    a2~ a~
    a8 a'\f a16( e) cis( a) e'2
  }
}

Organo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Larghetto"
    \mvTr a2~\p-\tasto a~
    a~ a~
    a~ a~
    a8 \brkBeam \clef treble a''\f a16( e) cis( a) e'2-\tasto
  }
}

BassFigures = \figuremode {
  r1
  r
  r
  r2 <8 _+>8 <7 5> <6 4> <5 _+>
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
