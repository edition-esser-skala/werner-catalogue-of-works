\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \major \time 12/8 \tempoMarkup "Vivace"
    g'16\f a h a g8 d'16 e fis e d8 g16 a h a g8 d' h g \gotoBar "10"
    g, d h g4 r8 r h'\p h r d d
    r g g r h h r2*3/2
    h,16 c d c h8 h16 c d c h8 r a a r d d
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \major \time 12/8 \tempoMarkup "Vivace"
    g'16\f a h a g8 d'16 e fis e d8 g16 a h a g8 d' h g \gotoBar "10"
    g, d h g4 r8 r d''\p d r a a
    r h h r g' g r2*3/2
    g,16 a h a g8 g16 a h a g8 r d d r a' a
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key g \major \time 12/8 \autoBeamOff \tempoMarkup "Vivace"
    R1. \gotoBar "10"
    r4 r8 r r g16[ a] h4. d8[ cis] d
    g4. g,4 g'8 \appoggiatura { fis16[ e] } d4 \appoggiatura { c16[ d] } e8 \appoggiatura { d16[ c] } h4 \appoggiatura { a16[ h] } c8
    h g r r r h a4. d4 h8
  }
}

SoliLyrics = \lyricmode {
  Be -- ley -- dig -- te
  Hoch -- heit ge -- züh -- met ſich zu
  rä -- chen, da -- mit ſie durch
}

Continuo = {
  \relative c {
    \clef bass
    \key g \major \time 12/8 \tempoMarkup "Vivace"
    g8 g' g fis fis fis e, e' e h h h \gotoBar "10"
    g4 r8 g h d g g g fis fis fis
    e e e h h c d d e fis fis fis
    g g g g, g' g fis fis fis f f f
  }
}

BassFigures = \figuremode {
  r4. <6>2. <6>4.
  r1.
  r
  r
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
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
