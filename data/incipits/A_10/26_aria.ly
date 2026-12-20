\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key d \minor \time 2/4 \tempoMarkup "[no tempo]"
    \partial 8 a'8^\conSord a( b) r a
    a( b) r a \gotoBar "16"
    d,4 r
    r8 b' b( a)
    r b b( a)
    r d d16.(\trill cis32) d8
    r cis cis( d)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key d \minor \time 2/4 \tempoMarkup "[no tempo]"
    \partial 8 r8 r^\conSord f f( e)
    r f f( e) \gotoBar "16"
    d4 r
    r8 f f( e)
    r f f( e)
    r f f16.\trill e32 f8
    r e a( gis)
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \twofourtime \key d \minor \time 2/4 \autoBeamOff \tempoMarkup "[no tempo]"
    \partial 8 r8 R2*2 \gotoBar "16"
    r4 r8 a
    a([ b)] r a
    a([ b)] r a
    d16([ cis] d4) d8
    d\trill cis r d
  }
}

SoliLyrics = \lyricmode {
  Wer
  nur auf
  Gott, auf
  Gott ver --
  trau -- et, ſein
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key d \minor \time 2/4 \tempoMarkup "[no tempo]"
    \partial 8 r8 r d d( cis)
    r d d( cis) \gotoBar "16"
    d a d,4
    r8 d' d( cis)
    r d d( c)
    r b' a gis
    r a a, h
  }
}

BassFigures = \figuremode {
  r8 r <6->4 <6>8
  r <6->4 <6>8
  r2
  r8 <6->4 <6>8
  r <6->4 <6>8
  r4 <\t>8 <5>
  r <_+>4 <6\\>8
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
        \set Staff.instrumentName = "Mardocheus"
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
}
