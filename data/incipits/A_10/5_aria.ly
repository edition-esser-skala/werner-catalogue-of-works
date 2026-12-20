\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    R1
    r2 g''8.\f g16 a h c8 \gotoBar "10"
    h,16 g c f, e8 d c4 r
    R1
    g''8.\p g16 a h c8~ c h r a
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c'8.\f c16 d e f8~ f e a, d
    g, c4 h8 c g'4 fis8 \gotoBar "10"
    h,16 g c f, e8 d c4 r
    r2 c'8.\p c16 d e f8~
    f e16 d c8 a' d,4 r
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    R1*2 \gotoBar "10"
    d8 c4 h8 c4 r
    R1*2
  }
}

Soli = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Vivace"
    R1*2 \gotoBar "10"
    r2 c4 d16[ e] f8~
    f e a, d g, c c h
    c4 r r8 d e a,
  }
}

SoliLyrics = \lyricmode {
  Wer ſich in __
  Ge -- dult nit weiß -- lich ſchick -- hen
  kan, der denkh waß
}

Continuo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c8 c'4 h8 c4 f,~
    f8 e d4 c16 d c h a4 \gotoBar "10"
    f'8 e16 f g8 g, c c'4 h8
    c4 f,4. e8 d4
    c8 c'16 h a4 g c,8 c'~
  }
}

BassFigures = \figuremode {
  r8 <3> <4 2> <5> <4> <3> <5> <6>
  <4 2> <6> <7> <6>4. <7>8 <6\\>
  <4 2> r <6 4> <5 3>4 <3>8 <4 2> <5>
  <4> <3> <5> <6> <5 2> <6> <7> <6>
  <4> <3> <7> <6> <4> <3> <5> <6>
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
      \new Staff {
        \set Staff.instrumentName = "vla"
        \Viola
      }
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
