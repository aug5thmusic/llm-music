\version "2.24.3"
\language "nederlands"

% Mazurka in F-sharp minor, for piano
% All pitches are fixed. In the right hand c is middle C, in the left
% it is the C an octave below. The three sections start at bars 1, 21, 45.

\header {
  title = \markup \fontsize #3 "Mazurka"
  subtitle = \markup \normal-text \large
    \concat { "in F" \raise #0.6 \teeny \sharp " minor" }
  tagline = ##f
  pdftitle = "Mazurka in F-sharp minor"
  pdfsubject = "Solo piano"
}

#(set-global-staff-size 18.2)
\paper {
  #(set-paper-size "a4")
  top-margin = 13\mm
  bottom-margin = 14\mm
  left-margin = 16\mm
  right-margin = 16\mm
  indent = 0
  ragged-last-bottom = ##f
  print-first-page-number = ##f
  markup-system-spacing.basic-distance = #16
  system-system-spacing.basic-distance = #19
  system-system-spacing.padding = #3
  oddHeaderMarkup = \markup \unless \on-first-page-of-part
    \fill-line { \null \small \italic "Mazurka" \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \markup \unless \on-first-page-of-part
    \fill-line { \fromproperty #'page:page-number-string \small \italic "Mazurka" \null }
}

% One four-bar phrase to a system.
phrases = {
  \autoLineBreaksOff
  \repeat unfold 4 { s2.*4 \break }
  s2.*4 \pageBreak
  \repeat unfold 5 { s2.*4 \break }
  s2.*4 \pageBreak
  \repeat unfold 5 { s2.*4 \break }
  s2.*4
}

openingRH = \fixed c' {
  \tempo "Tempo di mazurka" 4 = 126
  r4 \acciaccatura d'8 cis'4->( a8 gis) |
  fis4( eis8 fis gis4->) |
  r4 \acciaccatura b8 a4->( fis8 e!) |
  d8( cis b,4--) r8 cis( |

  % The third beat of bar 6 leans over the bar line.
  fis8.^\markup \italic "con grazia" gis16 cis'4-> a8 fis) |
  eis8.( fis16 gis4) \acciaccatura b8 a4->( |
  gis8 fis d'4.-> cis'8 |
  b16 a gis fis eis4) r8 cis( |

  fis8. gis16 cis'4-> ais8 cis') |
  e'8.( d'16 b4) d'4->(~ |
  d'8 cis' b a gis4-- |
  b8. gis16 a4) r8 e |

  << { a8.( b16 e'4-> cis'8 a) } \\ { e4 g! fis8 e } >> |
  << { fis'4.->( e'8 d' cis') } \\ { a2 fis4 } >> |
  b8.( cis'16 d'4-> g'8 fis' |
  eis'16 fis' gis' fis' eis'8 d' cis' b) |

  a8.( b16 cis'4-> a8 fis) |
  d8.( eis16 fis4) \acciaccatura a8 gis4->( |
  fis8^\markup \italic "poco rit." eis b4-> a16 gis fis eis |
  fis4) r4 r4 \bar "||"
}

openingLH = \fixed c {
  <fis, cis>4--_\markup \small \italic "con Ped." <a cis'>-. r |
  cis, <b, eis gis>-. <b, eis gis>-- |
  <b,, fis,> <a, d fis>-. r |
  gis, <gis, d fis> <gis, cis eis>-. |

  fis, <a cis'>-- <a cis'>-. |
  cis, <b, eis gis>-. <b, eis gis>-- |
  b,, <fis b d'>-- <fis b d'>-. |
  cis, <b, cis gis>-. <b, cis gis>-. |

  fis, <e fis ais>-- <e fis ais>-. |
  b,, <fis b d'>-. <fis b d'>-- |
  e, <gis b d'>8( <a cis'> <b d'>4--) |
  a, <e a cis'>-. r |

  a, <cis e a>-. <cis g a>-. |
  d <fis a d'>-- <fis a d'>-. |
  b, <g b d'>-- <g b d'>-. |
  cis <gis b d'>-. <eis gis cis'>-. |

  a, <fis a cis'>-- <e a cis'>-. |
  gis, <b, d fis>-. <b, d eis>-- |
  cis, <gis, cis eis>-- <b, cis gis>-. |
  <fis, cis> <a cis'>-. r |
}

middleRH = \fixed c' {
  \tempo "Poco più vivo" 4 = 144
  d'8-.[ e'-.] <a fis'>4->( <gis e'>8 <a fis'>) |
  <b gis'>4-. <cis' a'>-. <d' b'>->( |
  <cis' a'>8 <b gis'> <a fis'>4) \acciaccatura gis'8 <a fis'>8( <gis e'>) |
  <fis d'>4-. r a-> |

  d'8-.[ e'-.] <a fis'>4->( <gis e'>8 <a fis'>) |
  b'8.( a'16 gis'4-> b'8 gis') |
  a'4( g'!8 fis' e'4->) |
  <fis d'>2( <e cis'>8 <d b>) |

  << { b8.^\markup \italic "cantabile" ( cis'16 d'2->~ |
       d'8 e' cis'4 b) }
     \\ { d4( g fis | e2.) } >> |
  ais8.( b16 cis'4.-> d'8 |
  e'8 d' b4) r8 fis( |

  b8. cis'16 d'4-> fis'8 e') |
  g'4.->( fis'8 e' d' |
  cis'16 d' e' fis' g'8-> fis' e' cis' |
  d'4) \acciaccatura e'8 d'4->( a8 fis) |

  d'8.( e'16 fis'4-> e'8 d') |
  cis'4( \acciaccatura d'8 cis'4-> a8 fis) |
  dis'8.( e'16 fis'4-> e'8 dis') |
  e'4( e'8 d'! cis' b) |

  fis'4.->^\markup \italic "stringendo" ( e'8 d' cis') |
  d'8.( cis'16 b4) \acciaccatura d'8 cis'4->( |
  b8 a gis16 a b cis' d' e' fis' gis' |
  a'8.^\markup \italic "rit." gis'16 eis'4->) r8 cis \bar "||"
}

middleLH = \fixed c {
  % Hold D with the fifth finger, releasing the double notes lightly.
  << { a4 <fis a>-. <fis a>-. | b <gis b>-. <gis b>-. |
       a <fis a>-. <fis a>-. | a d'8( cis' b a) }
     \\ { d2.~ | d~ | d~ | d } >> |

  <d, a,>4 <fis a d'>-- <fis a d'>-. |
  d, <gis b e'>-- <gis b e'>-. |
  cis, <g a e'>-. <g a e'>-- |
  d, <fis a d'> <a, e g> |

  g, <d g b>-. <d g b>-- |
  a, <cis g a>-- <cis g a>-. |
  ais, <e fis cis'>-- <e fis cis'>-. |
  b, <d fis b>-. r |

  g, <d g b>-- <d g b>-. |
  e, <g b e'>-- <g b e'>-. |
  a, <g a cis'>-- <g a cis'>-. |
  d <fis a>-. <fis a>-. |

  <d, d> <fis a d'>-- <fis a d'>-. |
  <cis, cis> <fis a cis'>-- <fis a cis'>-. |
  <c,! c!> <fis a dis'>-- <fis a dis'>-. |
  <b,, b,> <g b e'>-- <g b e'>-. |

  <ais,, ais,> <e fis cis'>-- <e fis cis'>-. |
  <a,,! a,!> <d fis b>-. <d fis b>-- |
  <gis,, gis,> <b, d fis> <b, d fis> |
  <cis, cis> <cis eis b>-> r |
}

returnRH = \fixed c' {
  \tempo "Tempo I" 4 = 126
  << { fis8.^\markup \italic "dolce" ( gis16 cis'4-> a8 fis) |
       eis8.( fis16 gis4) \acciaccatura b8 a4->( |
       gis8 fis d'4.-> cis'8 |
       b16 a gis fis eis4) r8 cis' }
     \\ { cis2( d4 | cis b, cis) | d4 fis8( eis fis gis |
          d4 cis) s4 } >> |

  fis'8.( gis'16 cis''4-> ais'8 cis'') |
  e''8.( d''16 b'4) \acciaccatura e''8 d''4->(~ |
  d''16 cis'' b' cis'' d''8 b' gis' e' |
  cis'8. b16 a4) r8 e( |

  <e a>8. <fis b>16 <g! e'>4-> <e cis'>8 <cis a>) |
  <a fis'>4.->( <g e'>8 <fis d'> <e cis'>) |
  <d b>8.( <e cis'>16 <g d'>4-> <g g'>8 <fis fis'> |
  <eis eis'>4) \tuplet 6/4 { gis'!16( fis' eis' d' cis' b }
  \tuplet 6/4 { a gis fis eis d cis) } |

  fis8.( gis16 cis'4-> a8 fis) |
  d8.( eis16 fis4) \acciaccatura a8 gis4->( |
  fis8 eis b4-> \tuplet 5/4 { a16 b gis fis eis } |
  fis4) r4 r |

  % A trace of the drone, now on F-sharp.
  \tempo "Meno mosso" 4 = 108
  r4 \acciaccatura d'8 cis'4->( a8 gis) |
  fis4( eis8 fis gis4--) |
  r4 \acciaccatura b8 a4->( fis8 e!) |
  d8( cis b,4--) r8 cis( |

  fis8. gis16 cis'4-> a8 fis) |
  << { d'4.->^\markup \italic "smorzando" ( cis'8 b a | gis4 fis eis) } \\
     { fis2( d4 | b,2 cis4) } >> |
  <a, cis fis>2.\fermata \bar "|."
}

returnLH = \fixed c {
  <fis, cis>4 <fis a>-- <fis a>-. |
  cis, <eis gis>-. <eis gis b>-- |
  b,, <d fis b>-- <d fis b>-. |
  cis, <b, eis gis>-. r |

  <fis, fis> <ais cis' e'>-- <ais cis' e'>-. |
  b, <b d' fis'>-. <b d' fis'>-- |
  <e, e> <gis b d'>-. <gis b d'>-- |
  a, <e a cis'>-. r |

  <a,, a,> <e a cis'>-- <e g a>-. |
  <d, d> <fis a d'>-- <fis a d'>-. |
  <b,, b,> <g b d'>-- <g b d'>-. |
  <cis, cis> <gis cis' eis'>-- <b, cis gis>-. |

  d, <fis a d'>-- <fis a d'>-. |
  b,, <d fis b>-. <b, d fis>-- |
  cis, <cis eis b>-- <b, cis gis>-. |
  <fis, cis> <a cis'>-. r |

  << { cis4( d cis | b, eis cis) | d4( cis b,) }
     \\ { fis,2.~ | fis,~ | fis, } >> |
  cis,4 <gis, d fis> <gis, b, eis> |

  fis,4 <fis a cis'>-- <fis a cis'>-. |
  b,, <d fis b>-- <gis, b, fis> |
  cis, <gis, cis> <gis, b,> |
  <fis,, fis,>2.\fermata |
}

% Shared dynamic contour for the two hands.
expression = {
  s2.\p | s4\< s4 s4\! | s2.\> | s2\! s4 |
  s2.\p | s2 s4\< | s4 s2\> | s2\! s8 s8\mp |
  s2.\< | s4 s4\! s4\> | s2. | s2\! s8 s8\p |
  s2.\< | s2. | s4 s2\f | s2.\> |
  s2.\mp | s2 s4\< | s4 s4\> s4 | s2.\p |

  s2.\p | s2\< s4\! | s2.\> | s2\! s4 |
  s2.\mp | s2.\< | s4\! s2\> | s2.\! |
  s2.\p | s2.\< | s4 s2\> | s2\! s8 s8\mp |
  s2.\< | s2. | s4 s2\mf | s2.\> |
  s2.\p | s2. | s2.\< | s2. |
  s2.\mf | s2 s4\< | s2. | s4\f s4\> s8\! s8\p |

  s2. | s2 s4\< | s4 s2\> | s2\! s8 s8\mp |
  s2.\< | s2\! s4\> | s2. | s2\! s8 s8\mf |
  s2.\< | s2. | s4 s2\f | s4\sf s2\> |
  s2.\p | s2 s4\< | s4 s2\> | s2.\pp |
  s2.\pp | s2.\< | s2.\mp | s2.\> |
  s2.\pp | s2.\< | s4\! s2\> | s2.\ppp |
}

upper = {
  \clef treble \time 3/4 \key fis \minor
  \openingRH
  \barNumberCheck #21
  \key d \major \middleRH
  \barNumberCheck #45
  \key fis \minor \returnRH
  \barNumberCheck #69
}

lower = {
  \clef bass \time 3/4 \key fis \minor
  \openingLH
  \barNumberCheck #21
  \key d \major \middleLH
  \barNumberCheck #45
  \key fis \minor \returnLH
  \barNumberCheck #69
}

\score {
  \new PianoStaff <<
    \new Staff = "RH" << \upper \phrases >>
    \new Dynamics \expression
    \new Staff = "LH" \lower
  >>
  \layout {
    \context { \Score \override BarNumber.font-size = #-2 }
  }
}

% A few breaths at cadences, and the acceleration into the reprise.
timing = {
  s2.*18
  \tempo 4 = 120 s2 \tempo 4 = 110 s4 |
  \tempo 4 = 106 s2. |
  s2.*8
  \tempo 4 = 136 s2.*4
  \tempo 4 = 144 s2.*8
  \tempo 4 = 148 s2. | \tempo 4 = 152 s2. | \tempo 4 = 156 s2. |
  \tempo 4 = 132 s4 \tempo 4 = 105 s4 \tempo 4 = 92 s8 \tempo 4 = 122 s8 |
  s2.*11
  \tempo 4 = 115 s4 \tempo 4 = 121 s2 |
  \tempo 4 = 126 s2.*2
  \tempo 4 = 120 s2 \tempo 4 = 107 s4 |
  \tempo 4 = 103 s2. |
  s2.*5
  \tempo 4 = 100 s2. | \tempo 4 = 92 s2 \tempo 4 = 76 s4 |
  \tempo 4 = 60 s2. |
}

% Pedal for MIDI. Catch the bass and clear the final, lifted chord.
lightPed = { s4\sustainOn s8 s8\sustainOff s4 }
fullPed = { s2\sustainOn s8 s8\sustainOff }
pedalling = {
  \fullPed \lightPed \fullPed \lightPed
  \repeat unfold 2 { \fullPed \lightPed \fullPed \lightPed }
  \lightPed \fullPed \fullPed \lightPed
  \fullPed \lightPed \lightPed \lightPed
  s2.*4
  \lightPed \lightPed \lightPed \lightPed
  \fullPed \fullPed \lightPed \lightPed
  \fullPed \fullPed \lightPed \lightPed
  \repeat unfold 4 { \lightPed }
  \fullPed \fullPed \lightPed \lightPed
  \repeat unfold 2 { \fullPed \lightPed \fullPed \lightPed }
  \lightPed \fullPed \fullPed \lightPed
  \fullPed \lightPed \lightPed \lightPed
  \lightPed \lightPed \fullPed \lightPed
  \fullPed \lightPed \fullPed \fullPed
}

\score {
  \new PianoStaff <<
    \new Staff = "RH" \with {
      midiInstrument = "acoustic grand"
      midiMinimumVolume = #0.0
      midiMaximumVolume = #0.94
    } << \upper \expression \timing \pedalling >>
    \new Staff = "LH" \with {
      midiInstrument = "acoustic grand"
      midiMinimumVolume = #0.0
      midiMaximumVolume = #0.71
    } << \lower \expression \pedalling >>
  >>
  \midi {
    \context { \Voice \remove Dynamic_performer }
    \context { \Staff \consists Dynamic_performer }
  }
}
