\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key f \major \time 4/8 \tempoMarkup "Allegro"
    f8.\trill e32( f) a8.\trill g32( a)
    c8[-! f-! a-! c]-! \gotoBar "29"
    r4 a8 f,
    r4 c''8 c,
    r4 f8 f,
    a'16( g) f( e) d( c) b( a)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key f \major \time 4/8 \tempoMarkup "Allegro"
    f8.\trill e32( f) a8.\trill g32( a)
    c8[-! f-! a-! c]-! \gotoBar "29"
    r4 a8 f,
    r4 c''8 c,
    r4 f8 f,
    f'16( e) d( c) b( a) g( f)
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key f \major \time 4/8 \autoBeamOff \tempoMarkup "Allegro"
    R2*2 \gotoBar "29"
    f,4. \tuplet 3/2 8 { a16[ g f] }
    c'4. \tuplet 3/2 8 { e16[ d c] }
    f4 f,
    c' r8 f
  }
}

SoliLyrics = \lyricmode {
  Jam -- mer,
  E -- lend,
  Noth zeigt
  ſich, zeigt
}

Continuo = {
  \relative c {
    \clef bass
    \key f \major \time 4/8 \tempoMarkup "Allegro"
    f8[ f f f]
    f[ f f f] \gotoBar "29"
    f[ f f f]
    e[ e e e]
    d[ d d d]
    a[ a a a]
  }
}

BassFigures = \figuremode {
  r2
  r
  r
  r
  r
  <6>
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
        \set Staff.instrumentName = "Haman"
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
