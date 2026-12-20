\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Largo"
    a''4^\conSord e16([ cis8.) d16( h8.)]
    cis32(\trill h) cis8. a32(\trill gis) a8. e32(\trill d) e8.
    cis4 r r \gotoBar "17"
    R2.
    r8 r16 a'' e32(\trill d) e8. cis32(\trill h) cis8.
    a4 r r
    R2.
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Largo"
    cis8(^\conSord e) cis'16([ a8.) h16( gis8.)]
    a32(\trill gis) a8. e32(\trill d) e8. cis32(\trill h) cis8.
    a4 r r \gotoBar "17"
    R2.
    r8 r16 cis' a32(\trill gis) a8. e32(\trill d) e8.
    cis4 r r
    R2.
  }
}

ViolaI = {
  \relative c' {
    \clef alto
    \key a \major \time 3/4 \tempoMarkup "Largo"
    R2.*2
    a'4 e16([ cis8.) d16( h8.)] \gotoBar "17"
    R2.*3
    r8 r16 a' e32(\trill d) e8. cis32(\trill h) cis8.
  }
}

ViolaII = {
  \relative c' {
    \clef alto
    \key a \major \time 3/4 \tempoMarkup "Largo"
    R2.*2
    e,8( a) cis16([ a8.) h16( gis8.)] \gotoBar "17"
    R2.*3
    r8 r16 cis' a32(\trill gis) a8. e32(\trill d) e8.
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key a \major \time 3/4 \autoBeamOff \tempoMarkup "Largo"
    R2.*3 \gotoBar "17"
    a4 e'16([ cis8.)] d16([ h8.)]
    cis4 r r
    a e h'32[ cis d8.]
    \appoggiatura d4 cis2 r4
  }
}

SoliLyrics = \lyricmode {
  Ein klu -- ger
  Mann
  ſo vill er
  kann
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/4 \tempoMarkup "Largo"
    a'2\p e4
    a,2 r4
    a'2 e4 \gotoBar "17"
    a,2 e'4
    a2 r4
    a, cis h
    a2 r4
  }
}

BassFigures = \figuremode {
  r2.
  r
  r
  r
  r
  r4 <6> <6\\>
  r2.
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
      \new GrandStaff <<
        \set GrandStaff.instrumentName = "vla"
        \new Staff {
          \set Staff.instrumentName = "1"
          \ViolaI
        }
        \new Staff {
          \set Staff.instrumentName = "2"
          \ViolaII
        }
      >>
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "Theres"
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
