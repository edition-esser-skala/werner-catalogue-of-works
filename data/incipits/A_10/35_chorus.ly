\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Largo"
    r8 f16. a32 c8 f r c16. e32 g8 c
    r a,16. c32 f8 a g16. c32 e,16. g32 c,4
    r8 a16. c32 f4 r8 cis16. e32 a4
    r8 g16. d32 h8 h' c16. e,32 c16. g32 e4
    r8 e'16. g32 c4 r8 a,16. c32 f4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Largo"
    r4 r8 a'16. c32 g8 c, r c'16. g'32
    a8 f, r f' e16. g32 c,16. e32 g,8 e16. g32
    c,4 r8 a'16. f32 e4 r8 c'16. a32
    d,8 g'16. d32 h8 g' e16. c32 g16. e32 c8 e16. g32
    c4 r8 c,16. e32 f4 r8 g16. b32
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Largo"
    c'4 f4. e8 g g
    c,4 f e r8 c
    c c d d cis e d c
    c4 h c r8 e
    e e e g f4 f8 es
  }
}

SopranoLyrics = \lyricmode {
  Ô himm -- li -- ſcher Aſs --
  ve -- _ re! be --
  ſchü -- tze dei -- ne Brauth, be -- ſchü -- tze
  dei -- ne Brauth die --
  weil ſie dir zur Eh -- re in
}

TenoreI = {
  \relative c' {
    \clef tenor
    \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Largo"
    c2 c8 c e g
    f c4 d8 g,4 r8 e'
    c c f f e cis a c
    d4. d8 e4 r8 e
    g g g e c4 c8 b
  }
}

TenoreILyrics = \lyricmode {
  Ô himm -- li -- ſcher Aſs --
  ve -- _ _ re! be --
  ſchü -- tze dei -- ne Brauth, be -- ſchü -- tze
  dei -- ne Brauth die --
  weil ſie dir zur Eh -- re in
}

TenoreII = {
  \relative c' {
    \clef tenor
    \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Largo"
    a2 g8 g c c
    a4. h8 c4 r8 g
    a a a a a a a a
    d,4 g g r8 c
    c c c c f,4 f8 g
  }
}

TenoreIILyrics = \lyricmode {
  Ô himm -- li -- ſcher Aſs --
  ve -- _ re! be --
  ſchü -- tze dei -- ne Brauth, be -- ſchü -- tze
  dei -- ne Brauth die --
  weil ſie dir zur Eh -- re in
}

Basso = {
  \relative c {
    \clef bass
    \key f \major \time 4/4 \autoBeamOff \tempoMarkup "Largo"
    f2 c'8 c e, e
    f2 c4 r8 c
    f f d d a' a f a
    g4. g8 c,4 r8 c'
    b b b b a4 a8 g
  }
}

BassoLyrics = \lyricmode {
  Ô himm -- li -- ſcher Aſs --
  ve -- re! be --
  ſchü -- tze dei -- ne Brauth, be -- ſchü -- tze
  dei -- ne Brauth die --
  weil ſie dir zur Eh -- re in
}

Continuo = {
  \relative c {
    \clef bass
    \key f \major \time 4/4 \tempoMarkup "Largo"
    f2 c'4 e,
    f2 c4 r8 c
    f f d d a' a f a
    g4 g, c r8 c'
    b4. b8 a4. g8
  }
}

BassFigures = \figuremode {
  r2 <4>8 <3> <6>4
  r1
  r2 <_+>4 <6>8 <_!>
  <4>4 <_!>2.
  <4 2>2 <6>4. <6->8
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
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "S"
        \new Voice = "Soprano" { \dynamicUp \Soprano }
      }
      \new Lyrics \lyricsto Soprano \SopranoLyrics

      \new Staff {
        \set Staff.instrumentName = "T 1"
        \new Voice = "TenoreI" { \dynamicUp \TenoreI }
      }
      \new Lyrics \lyricsto TenoreI \TenoreILyrics

      \new Staff {
        \set Staff.instrumentName = "T 2"
        \new Voice = "TenoreII" { \dynamicUp \TenoreII }
      }
      \new Lyrics \lyricsto TenoreII \TenoreIILyrics

      \new Staff {
        \set Staff.instrumentName = "B"
        \new Voice = "Basso" { \dynamicUp \Basso }
      }
      \new Lyrics \lyricsto Basso \BassoLyrics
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
