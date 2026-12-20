\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Recitativo"
    r8^\part "Mardocheus" a a16 a d fis, g8 g r cis
    e a, cis a fis fis r fis
    ais8. ais16 h8 cis d4 r8 fis
    h, h e h cis cis r4
  }
}

SoliLyrics = \lyricmode {
  Ô daß ich dich nur kön -- te mit
  mei -- ner Freun -- din ſprä -- chen! Es
  möcht ſich ja mein Hertz in
  tau -- ſend Stuckh zer -- bre -- chen.
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Recitativo"
    d2 e
    cis d
    cis h
    g' fis4 fis8 a
  }
}

BassFigures = \figuremode {
  <_+>2 <6\\>
  <6> <_+>
  <6\\> <[5\+]>
  <7>4 <6> <[5\+] _+>4 <6 _!>8 <_+>
}

\score {
  <<
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "soli"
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
