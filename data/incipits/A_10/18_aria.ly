\version "2.24.2"
\include "header.ly"

sbThirtyOn = {
  \set subdivideBeams = ##t
  \set strictBeatBeaming = ##t
}

ViolinoI = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Andante"
    R1
    f'8.\f\trill e32 d c8.\trill b32 a g8 c,~ c16 b' a g \gotoBar "8"
    \sbThirtyOn f16.( f'32) d64( c b16.) \sbOff a8( g16.)\trill f32 f4 r
    r2 r8 c'\p \tuplet 3/2 8 { d16 e f } f8
    r2 r8 f,32( c'16.) c32( b16.) b32( a16.)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Andante"
    f'8.\trill\f e32 d c8.\trill b32 a g8 c,~ c16 b' a g
    a8 f r16 a g f \sbOn e( f) f16.\trill e64( f) \sbOff g8 f16 e \gotoBar "8"
    f8. g16 f8( e16.)\trill f32 f4 r
    r2 r8 c'\p \tuplet 3/2 8 { f16 g a } a8
    r2 r8 f,32( c'16.) c32( b16.) b32( a16.)
  }
}

SoliA = {
  \relative c {
    \clef tenor
    \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
    R1*2 \gotoBar "8"
    r2 r4 r8 a16[ b]
    c8 c \tuplet 3/2 8 { c16[ d e] e[ d c] } f8 f, r c'
    \tuplet 3/2 8 { d16[ e f] } c8 \appoggiatura c b8.\trill a16 a4 r
  }
}

SoliALyrics = \lyricmode {
  Wan
  Gnad und Huld ver -- ſcher -- zet, ſtelt
  ſich Ver -- zweif -- lung dar.
}

SoliB = {
  \relative c' {
    \clef tenor
    \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
    R1*2 \gotoBar "8"
    R1*2
    r2 r4 r8 f,
  }
}

SoliBLyrics = \lyricmode {
  Der
}

Continuo = {
  \relative c {
    \clef bass
    \key f \major \time 4/4 \tempoMarkup "Andante"
    f,8 g a b c d e c
    f, g a b c d e c \gotoBar "8"
    d b c c, f f'16 g a8 f
    e d c b a a'16 g a8 f
    b a g c, f a g f
  }
}

BassFigures = \figuremode {
  r1
  r
  r8 <6> <6 4> <5 3> r2
  r <6>
  r4 <7>8 q r2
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
        \set Staff.instrumentName = "Bigthan"
        \new Voice = "SoliA" { \dynamicUp \SoliA }
      }
      \new Lyrics \lyricsto SoliA \SoliALyrics

      \new Staff {
        \set Staff.instrumentName = "Theres"
        \new Voice = "SoliB" { \dynamicUp \SoliB }
      }
      \new Lyrics \lyricsto SoliB \SoliBLyrics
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
