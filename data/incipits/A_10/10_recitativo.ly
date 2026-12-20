\version "2.24.2"
\include "header.ly"

Soli = {
  \relative c' {
    \clef tenor
    \key g \major \time 3/4 \autoBeamOff \tempoMarkup "Tempo giusto"
      \once \override Staff.TimeSignature.style = #'single-number
    R2.*2 \gotoBar "7"
    r4 h4. \tuplet 3/2 8 { h16[ a g] }
    d'4 r8 d16[ e] fis8 \tuplet 3/2 8 { fis16[ e d] }
    g4 h,4. \tuplet 3/2 8 { h16[ c d] }
  }
}

SoliLyrics = \lyricmode {
  Wan der
  Neyd daß Hert -- ze
  quellt iſt der
}

Continuo = {
  \relative c {
    \clef bass
    \key g \major \time 3/4 \tempoMarkup "Tempo giusto"
      \once \override Staff.TimeSignature.style = #'single-number
    g'4 r8 g g, g'
    fis e16 fis d8 d' d, c' \gotoBar "7"
    g,4 r8 g' g, g'
    fis e16 fis d8 d' d, c'
    h a16 h g8 g' g, f'
  }
}

BassFigures = \figuremode {
  %tacet
}

\score {
  <<
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "Bigthan"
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
