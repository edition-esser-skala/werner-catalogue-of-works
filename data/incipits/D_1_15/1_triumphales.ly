\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Allegretto"
    e'16 g32 f e16 c g e g c e g32 f e16 c g e g c \gotoBar "6"
    e,8 r r16 c'' g e c8 r r16 e, g c
    e c e a fis a g h a fis d g fis d, fis a
    d8 d d h'16 a h8 fis r h16 a
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Allegretto"
    c'16 e32 d c16 g e c e g c e32 d c16 g e c e g \gotoBar "6"
    c,8 r r16 e' c g e8 r r16 c e g
    c8. e16 a,8 h16 d d, a' h g a8 d,
    r4 r8 d'16 d d8 d r d16 d
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegretto"
    R1 \gotoBar "6"
    r8 e'16^\tutti d e8 e r16 e e d e8 e
    e e d d d d16 d d8 d
    d d d8. d16 d8 d16 d d4
  }
}

SopranoLyrics = \lyricmode {
  Tri -- um -- pha -- les pa -- ra -- te pal -- mas,
  im -- mor -- ta -- les ne -- cti -- te lau -- ros,
  et vi -- cto -- ri -- as de -- can -- "ta -"
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegretto"
    R1 \gotoBar "6"
    r8 g'16^\tutti g g8 g r16 g g g g8 g
    g a fis g a g16 g fis8 fis
    r4 r8 g16 a g8 fis16 fis r8 g16 a
  }
}

AltoLyrics = \lyricmode {
  Tri -- um -- pha -- les pa -- ra -- te pal -- mas,
  im -- mor -- ta -- les ne -- cti -- te lau -- ros,
  et vi -- cto -- ri -- as de -- "can -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegretto"
    R1 \gotoBar "6"
    r8 c16^\tutti h c8 c r16 c c h c8 c
    c c a h d h16 h a8 a
    r4 r8 h16 a h8 a16 a r8 h16 a
  }
}

TenoreLyrics = \lyricmode {
  Tri -- um -- pha -- les pa -- ra -- te pal -- mas,
  im -- mor -- ta -- les ne -- cti -- te lau -- ros,
  et vi -- cto -- ri -- as de -- "can -"
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegretto"
    R1 \gotoBar "6"
    r8 c'16^\tutti g e8 c r16 c' c g e8 c
    c' a d g, fis g16 g d8 d
    r4 r8 g16 fis g8 d16 d r8 g16 fis
  }
}

BassoLyrics = \lyricmode {
  Tri -- um -- pha -- les pa -- ra -- te pal -- mas,
  im -- mor -- ta -- les ne -- cti -- te lau -- ros,
  et vi -- cto -- ri -- as de -- "can -"
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Allegretto"
    c4 r8 c' c,4 r8 c' \gotoBar "6"
    r8 c16-\tutti g e8 c r16 c' c g e8 c
    c' a d g, fis g d d
    r4 r8 g16 fis g8 d r g16 fis
  }
}

BassFigures = \figuremode {
  r1
  r
  r4 <_+>2 <_+>4
  r1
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
        \set Staff.instrumentName = "S"
        \new Voice = "Soprano" { \dynamicUp \Soprano }
      }
      \new Lyrics \lyricsto Soprano \SopranoLyrics

      \new Staff {
        \set Staff.instrumentName = "A"
        \new Voice = "Alto" { \dynamicUp \Alto }
      }
      \new Lyrics \lyricsto Alto \AltoLyrics

      \new Staff {
        \set Staff.instrumentName = "T"
        \new Voice = "Tenore" { \dynamicUp \Tenore }
      }
      \new Lyrics \lyricsto Tenore \TenoreLyrics

      \new Staff {
        \set Staff.instrumentName = "B"
        \new Voice = "Basso" { \dynamicUp \Basso }
      }
      \new Lyrics \lyricsto Basso \BassoLyrics
    >>
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "org" "b" }
        \Organo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
}
