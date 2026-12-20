\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key f \major \time 2/4 \tempoMarkup "Molto andante"
    f'16.\f c32 c8~ c16 g'32( a b a) g16
    a16. f,32 f8\trill r16 f'32 g a b c16 \gotoBar "10"
    f,8\p c a f
    R2
    r8 b\p \tuplet 3/2 8 { g'16 f e } e8
    R2*2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key f \major \time 2/4 \tempoMarkup "Molto andante"
    a''16\f a,32( b c b) a16 g'8 e
    \sbOn \tuplet 3/2 8 { c16 b a } b16. c32 \sbOff f,8 f' \gotoBar "10"
    f\p a c, a
    R2
    r4 r8 c,\p
    \tuplet 3/2 8 { a'16 g f } f8 r4
    R2
  }
}

Soli = {
  \relative c {
    \clef bass
    \twofourtime \key f \major \time 2/4 \autoBeamOff \tempoMarkup "Molto andante"
    R2*2 \gotoBar "10"
    f4. a8
    c c, g' \tuplet 3/2 8 { a16[ b c] }
    b2\trill
    a4 a8 h
    c g a e
  }
}

SoliLyrics = \lyricmode {
  Gleich wie
  ho -- he Klip -- pen
  pran --
  gen, da ſie
  an den Gi -- pfel
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key f \major \time 2/4 \tempoMarkup "Molto andante"
    f8\f a e c
    f g a f \gotoBar "10"
    f,4 f'
    e4. c8
    d g e c
    f, a'16 g f8 d
    e4 c
  }
}

BassFigures = \figuremode {
  r2
  r
  r
  r4. <6>8
  q4 <5>8 <\t>
  r4. <6!>8
  <6>4 q8 <5>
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
        \set Staff.instrumentName = "Assverus"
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
