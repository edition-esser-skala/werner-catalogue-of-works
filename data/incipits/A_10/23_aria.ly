\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Vivace"
    R1*2 \gotoBar "12"
    r2 d'8\p d,16 e fis g a8
    r2 d,8 a'16 g fis e d fis
    e8 a, r4 r2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Vivace"
    d'8\f d,16 e fis g a8 h cis d fis,
    g16 a h8 a g fis a16 g fis e d fis \gotoBar "12"
    r2 d'8\p d,16 e fis g a8
    r2 d,8 a'16 g fis e d fis
    e8 a, r4 r2
  }
}

Soli = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Vivace"
    R1*2\gotoBar "12"
    a'4. h16[ cis] d4 d,
    g16[ a h8] a[ g] fis4 r
    a4. h16[ cis] d8 h, h' d,
  }
}

SoliLyrics = \lyricmode {
  Ce -- der -- bau -- me
  ob ſie ſchon
  auf den Ber -- gen herr -- lich
}

Continuo = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \tempoMarkup "Vivace"
    d8 d'4 cis8 h a16 g fis8 e16 d
    e8 d cis4 d d' \gotoBar "12"
    d,8 d' cis a h h, fis' d
    e d cis4 d d'~
    d8 cis16 h cis8 a h4 gis
  }
}

BassFigures = \figuremode {
  r1
  r8 <6> q <5> r2
  r1
  r8 <6> q <5> r2
  <5 2>2. <5>4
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
}
