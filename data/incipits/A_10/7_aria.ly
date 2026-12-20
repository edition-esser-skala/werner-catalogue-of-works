\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 4/8 \tempoMarkup "Spiritoso"
    \partial 8 f8\f \sbOn b32( d16.) \tuplet 3/2 8 { d16\trill c d } b32( f'16.) \tuplet 3/2 8 { f16\trill es f }
    b,32( b'16.) \tuplet 3/2 8 { b16\trill a b } b,32( f'16.) \tuplet 3/2 8 { f16\trill es f } \gotoBar "14"
    b,8 b, r4
    R2
    \sbOn r16 b''\p \tuplet 3/2 8 { b\trill a b } r f \tuplet 3/2 8 { f\trill es f }
    r g \tuplet 3/2 8 { g\trill f g } r a, \tuplet 3/2 8 { a\trill g a }
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 4/8 \tempoMarkup "Spiritoso"
    \partial 8 f8\f \sbOn b32( d16.) \tuplet 3/2 8 { d16\trill c d } b32( f'16.) \tuplet 3/2 8 { f16\trill es f }
    b,32( b'16.) \tuplet 3/2 8 { b16\trill a b } b,32( f'16.) \tuplet 3/2 8 { f16\trill es f } \gotoBar "14"
    b,8 b, r4
    R2
    \sbOn r16 b''\p \tuplet 3/2 8 { b\trill a b } r f \tuplet 3/2 8 { f\trill es f }
    r g \tuplet 3/2 8 { g\trill f g } r a, \tuplet 3/2 8 { a\trill g a }
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key b \major \time 4/8 \autoBeamOff \tempoMarkup "Spiritoso"
    \partial 8 r8 R2*2 \gotoBar "14"
    r4 r8 f,
    b d \tuplet 3/2 8 { f16[ es d] es[ d c] }
    b4 r8 b
    \tuplet 3/2 8 { c16[ b c] } c16*2 \tuplet 3/2 8 { d16[ c d] } d16*2
  }
}

SoliLyrics = \lyricmode {
  Die
  Eh -- re iſt ein
  Schatz wor --
  nach al -- lein faſt
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 4/8 \tempoMarkup "Spiritoso"
    \partial 8 r8 b b' a a,
    g g' d d'\gotoBar "14"
    b, b' f d
    b4 a
    << { g'8 f16 es } \\ { g,4 } >> d'4
    es f
  }
}

BassFigures = \figuremode {
  r8 r4 <4 2>
  r <6>
  r2
  r
  r4 <6>
  q q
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
