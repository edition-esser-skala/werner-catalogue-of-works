\version "2.24.2"
\include "header.ly"

ViolinoSolo = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Largo"
    \partial 8 e'8 cis32( h) a8 cis'16 h32( e,16.) gis32( d16.) \sbOn cis32( h a16) e16 cis a16. e''32 e16.\trill d64( e) \sbOff \gotoBar "5"
    a,4 r a'~\p a32( e16.) fis32( cis16.)
    d32(\trill cis16.) h32(\trill a16.) gis32(\trill fis16.) e32(\trill d16.) \tuplet 3/2 8 { cis16 h a } a8 r4
    r2 r16 e''8 e16 e e8 e16
  }
}

Soli = {
  \relative c' {
    \clef soprano
    \key a \major \time 4/4 \autoBeamOff \tempoMarkup "Largo"
    \partial 8 r8 R1 \gotoBar "5"
    e'4~ e32([ h16.)] cis32([ gis16.)] a16([ gis)] a4.
    d32([\trill cis16.)] h32([\trill a16.)] gis32([\trill fis16.)] e32([\trill d'16.)] \appoggiatura d8 cis4 cis16([ dis)] dis([ e)]
    \tuplet 3/2 8 { h([ cis dis)] } e([ cis)] \appoggiatura h8 a8.\trill gis16 gis4 h8 \tuplet 3/2 8 { h16([\trill a h)] }
  }
}

SoliLyrics = \lyricmode {
  La -- ſter -- le -- ben
  dau -- ret, dau -- ret nur ei -- ne,
  ei -- ne kur -- tze Zeit, kom -- met
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Largo"
    \partial 8 r8 a a' gis e a a, cis a \gotoBar "5"
    a cis' gis e fis, fis' cis a
    h d e gis a a, a' fis
    gis e fis h, e fis gis e
  }
}

BassFigures = \figuremode {
  r8 r1
  r4. <6\\>2 <6>8
  r2.. <6\\>8
  r <6> <7> <7 _+> r2
}

\score {
  <<
    \new Staff {
      \set Staff.instrumentName = \markup \center-column { "vl" "solo" }
      \ViolinoSolo
    }
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "Esther"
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
