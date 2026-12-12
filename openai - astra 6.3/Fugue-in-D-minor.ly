\version "2.24.3"
\language "english"

% FUGUE IN D MINOR  |  Organ, four voices
% Original composition in the style of J. S. Bach.
% Pitches are absolute. Middle C is c'. Each music line is one measure.
% Run lilypond Fugue-in-D-minor.ly to engrave the score and write the MIDI.
%
% Registration suggestion
%   I, II   Balanced principal choruses at 8', 4' and 2'. The two hands
%           may play on the same manual. Keep the left hand clear.
%   Pedal   16' foundation, 8' principal, 4' octave. Add a mild reed
%           if the bass does not speak promptly in the room.
% Give the dotted rhythm its full value and lift before repeated notes.
% Allow a little space before the final chord.
%
% Guide to the entries
%   1-15   The alto opens. The soprano answers in bar 4 as the alto
%          moves to the lower staff. Tenor and pedal enter in 7 and 13.
%  20-31   Soprano in F major, tenor in C major, pedal in G minor.
%  32-35   The opening fifth turns downward in imitation.
%  36-41   Entries follow six beats apart, the pedal taking just the head.
%  46-51   The pedal doubles the note values of the subject. In bar 48
%          two A's in the same register replace the leap of an octave.
%  52-58   The soprano restores the original rhythm above a low D.
%          The left hand fills out the final D major chord.

#(set-global-staff-size 17.5)

\header {
  title = \markup \fontsize #1 "Fugue in D minor"
  subtitle = \markup \normal-text \italic "for organ in four voices"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  top-margin = 12\mm
  bottom-margin = 12\mm
  left-margin = 14\mm
  right-margin = 14\mm
  print-page-number = ##t
  print-first-page-number = ##f
  ragged-last-bottom = ##f
  indent = 11\mm
  short-indent = 0\mm
  system-system-spacing.basic-distance = #19
  system-system-spacing.minimum-distance = #13
  system-system-spacing.padding = #3
  markup-system-spacing.basic-distance = #13
  oddHeaderMarkup = \markup \if \should-print-page-number
    \fill-line { \null \small \italic "Fugue in D minor" \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \markup \if \should-print-page-number
    \fill-line { \fromproperty #'page:page-number-string \small \italic "Fugue in D minor" \null }
}

global = {
  \key d \minor
  \time 4/4
  \set Timing.beamExceptions = #'()
  \set Timing.beatStructure = 1,1,1,1
}

soprano = {
  % 1  Exposition
  s1 |
  s1 |
  s1 |
  a'4 d''8. e''16 c''8 b'16 a' gs'8 a' |
  b'8 e' e''16 d'' c'' b' c''8 a' f''16 e'' d'' c'' |
  d''8 b' gs' e'' c''16 b' a'8 b'8. a'32 b' |
  \voiceOne a'8 bf'16 g' f' e' f' g' a'8 bf' a'4~ |
  a'16 g' f' e' f'8 a' d'16 e' f' a' g'8 d' |
  e'16 f' g' e' a'8 e' d'16 e' f' g' g'4 |

  % 10  Link to the pedal answer
  f'8 a' d''16 c'' bf' a' bf'8 d'' g''16 f'' e'' d'' |
  e''8 c'' f''16 e'' d'' c'' d''8 f'' e''16 d'' c'' b' |
  c''8 e'' d''16 c'' b' a' gs'8 b' a'16 b' c'' d'' |

  % 13  Pedal answer
  c''8 e''16 d'' f'' e'' f'' g'' e''8 d'' e''4~ |
  e''16 d'' c'' b' c''8 gs' a'16 b' c'' e'' d''8 a' |
  b'16 c'' d'' b' e''8 b' a'16 b' c'' d'' b'8 gs' |

  % 16  Chain of suspensions
  a'16 b' c'' e'' d''8 c''~ c'' b'16 a' g'8 bf'~ |
  bf'8 a'16 g' f'8 a'~ a' g'16 f' e'8 g'~ |
  g'8 f'16 e' d'8 f' bf'16 a' g' f' e'8 f' |
  d''16 c'' bf' a' g'8 f' e' g' c''16 bf' a' g' |

  % 20  F major
  f'4 c''8. c''16 a'8 g'16 f' e'8 f' |
  g'8 c' c''16 bf' a' g' a'8 f' d''16 c'' bf' a' |
  bf'8 g' e' c'' a'16 g' f'8 g'8. f'32 g' |

  % 23  C major
  f'8 e'16 g' a'8. b'16 c''8 a' g'4~ |
  g'16 f' e' d' e'8 g' c''16 b' a' g' f'8 a' |
  a'16 b' c'' a' d''8 g'~ g' a'16 f' f'8 d' |

  % 26  Chromatic ascent
  e'8 g' c''16 b' a' g' bf'8 a' cs''16 b' a' g' |
  f'8 a' d''16 c'' bf' a' c''8 d'' ef''16 d'' c'' g' |
  g'8 bf' ef''16 d'' c'' bf' a'8 d'' fs'16 g' a' fs' |

  % 29  G minor
  g'8 bf'16 a' bf' a' bf' c'' d''8 ef'' d''4~ |
  d''16 c'' bf' a' bf'8 d'' g'16 a' bf' d'' c''8 g' |
  a'16 bf' c'' a' d''8 a' bf'16 c'' d'' c'' a'8 fs' |

  % 32  Inverted subject heads
  g'8 d'' c''16 bf' a' g' d''4 g'8. g'16 |
  bf'8 c''16 d'' ef''8 d'' c''8 ef'' g'16 a' bf' c'' |
  c''8. bf'16 c'' bf' c'' d'' a'8 d'' bf' c''~ |
  c''16 bf' a' g' f'8 e' d' f' a'16 g' f' e' |

  % 36  Stretto
  f'4 r4 r2 |
  r2 a'4 d''8. e''16 |
  c''8 bf'16 a' g'8 a' b'8 g' e''16 d'' c'' b' |
  c''8 a' f''16 e'' d'' c'' d''8 bf' a' d'' |
  c''16 bf' a'8 g'8. f'32 g' f'8 d''~ d'' c''16 bf' |
  g'8 bf' a'4~ a'16 g' f'8 g'4 |

  % 42  Rising sequence
  f'8 bf' d''16 c'' bf' a' g'8 c'' ef''16 d'' c'' bf' |
  a'8 d'' fs''16 e'' d'' c'' bf'8 ef'' g''16 f'' ef'' d'' |
  c''8 f'' a''16 g'' f'' e'' d''8 g''~ g''16 f'' e'' d'' |
  cs''8 a'~ a'16 g' f' e' f'8 d'' cs''8. b'32 cs'' |

  % 46  Augmentation
  d''8 f''16 e'' f'' e'' d'' c'' cs''8 e''~ e''16 d'' cs'' b' |
  a'4~ a'16 g' f' e' g'8 a' f'16 g' a' bf' |
  c''8 bf' a'8. a'16 f'8 g'16 a' bf'8 g' |
  a'8 c'' f''16 e'' d'' c'' d''4~ d''16 c'' bf' a' |
  bf'8 d'' g''16 f'' e'' d'' e''4~ e''16 d'' cs'' b' |
  a'8 c'' d''16 c'' bf' a' g'8 e' a'16 b' cs'' a' |

  % 52  Final entry
  d''4 a''8. a''16 f''8 e''16 d'' cs''8 d'' |
  e''8 a' a''16 g'' f'' e'' f''8 d'' bf''16 a'' g'' f'' |
  g''8 e'' cs'' a'' f''16 e'' d''8 e''8. d''32 e'' |

  % 55  Coda
  d''4~ d''16 c'' bf' a' bf'8 g' ef''16 d'' c'' bf' |
  a'8 d''~ d''16 c'' bf' a' g'8 bf' a'16 g' f' e' |
  f'8 a' d''16 c'' bf' a' bf'8 d'' cs''8. b'32 cs'' |
  d''1\fermata |
}

alto = {
  % 1  Exposition
  d'4 a'8. a'16 f'8 e'16 d' cs'8 d' |
  e'8 a a'16 g' f' e' f'8 d' bf'16 a' g' f' |
  g'8 e' cs' a' f'16 e' d'8 e'8. d'32 e' |
  \change Staff = "lower" d'8 f'16 e' f' e' f' g' a'8 f' e'4~ |
  e'16 d' c' b c'8 b a16 b c' d' d'8 a |
  b16 c' d' b e'8 c'~ c' f' d' e' |
  \change Staff = "upper" \voiceTwo f'8 e'16 d' cs'4 d'8 g' e' f' |
  cs'8 d'~ d'16 e' d' cs' a4 d'8 bf |
  bf8 g e' cs' a d' cs'4 |

  % 10  Link to the pedal answer
  d'16 e' f' g' a'8 f' g'16 a' bf' c'' d''8 bf' |
  g'16 a' bf' g' a'8 f'~ f'16 g' a' bf' g'8 c' |
  e'16 f' g' e' f'8 d' e'4~ e'8 gs' |

  % 13  Pedal answer
  a'2~ a'8 b'~ b' c'' |
  b'8 gs' e'4~ e'4 f'4 |
  f'4 e'8 d' e'4 d'4 |

  % 16  Chain of suspensions
  c'8 e' fs'16 g' a' fs' g'8 d' e'16 f' g' e' |
  f'8 c' d'16 e' f' d' e'8 d' cs'16 d' e' cs' |
  d'8 a bf16 c' d' bf d'4 c'4 |
  f'4 d'8 c'~ c' g e' c' |

  % 20  F major
  a8 r8 r4 r2 |
  r1 |
  r4 r8 g' f' c' d' e' |

  % 23  C major
  a4 c'16 d' e' d' g'8 f' d' e' |
  b8 c'~ c'16 d' e' b c'8 e' c'4~ |
  c'8 f' g' d' e'8 c'~ c' b |

  % 26  Chromatic ascent
  c'16 d' e' f' g'8 e' e'16 f' g' e' e'4 |
  d'16 e' f' g' a'8 f' g'16 a' bf' g' c''8 ef' |
  ef'16 f' g' a' g'4~ g'8 fs' d'4 |

  % 29  G minor
  d'4~ d'8 a' bf'8 g' a' bf' |
  a'8 g' d'2 ef'4 |
  ef'4 d'8 c' d'4 c'4 |

  % 32  Inverted subject heads
  d'8 r8 r4 r2 |
  r2 g'4 c'8. c'16 |
  ef'8 f'16 g' a'8 g' f'8 d'~ d' c' |
  d'4~ d'8 cs' a8 d' e' cs' |

  % 36  Stretto
  d'4 a'8. a'16 f'8 e'16 d' cs'8 d' |
  e'8 a a'16 g' f' e' f'8 d' bf'16 a' g' f' |
  g'8 e' cs' a f'16 e' d'8 e'8. d'32 e' |
  d'8 f' a' e' f'8 g' e' f' |
  g'8 d' e' cs' a8 f' d'4 |
  d'8 cs' e' d'~ d'4 cs'4 |

  % 42  Rising sequence
  d'4~ d'8 f' ef'4~ ef'8 g' |
  fs'8 a'~ a' fs' g'4~ g'8 bf' |
  a'8 c''~ c'' a' bf'8 d'' bf' g' |
  e'8 f' d'4~ d'8 f' e'4 |

  % 46  Augmentation
  f'4 a'8 f' e'16 f' g' e' a'8 g' |
  f'8 d' cs' d' e'4 d'8 f' |
  g'4 e'4 d'8 bf d' c' |
  f'16 g' a' g' a'8 f'~ f'4 g'8 d' |
  g'16 a' bf' a' bf'4 a'4~ a'8 g' |
  f'8 g' a' d'~ d'8 c' e' g' |

  % 52  Final entry
  f'8 a'16 bf' d'' c'' bf' a' a'8 bf' a'4~ |
  a'16 g' f' e' a'8 d'' d''16 c'' bf' a' bf'8 d'' |
  bf'16 a' g' f' e'8 cs'' a' f' g'4 |

  % 55  Coda
  f'4~ f'8 d' g' ef'~ ef' g' |
  fs'8 a' g' f' e' d'~ d' cs' |
  d'4~ d'8 f' g'4 e'8 g' |
  fs'1 |
}

tenor = {
  % 1  Exposition
  R1 |
  R1 |
  R1 |
  s1 |
  s1 |
  s1 |
  \clef bass d4 a8. a16 f8 e16 d cs8 d |
  e8 a, a16 g f e f8 d bf16 a g f |
  g8 e cs a f16 e d8 e8. d32 e |

  % 10  Link to the pedal answer
  d4 f8 d g4 bf8 g |
  c4 f,8 a, bf,4 c8 e |
  a,4 d8 f e d c b, |

  % 13  Pedal answer
  e8 c' d' a a8 f e a |
  gs8 b a e~ e8 a~ a f |
  f8 d' b gs a4 f8 e |

  % 16  Chain of suspensions
  e8 a~ a4 d'8 b c' g |
  c'8 a bf f bf g e4 |
  a8 f g d g4~ g8 a |
  d8 f bf a c4~ c8 e |

  % 20  F major
  f8 a16 g a g a bf c'8 d' c' a |
  e16 f g e a8 e f16 g a bf bf8 f |
  g16 a bf g c'8 e f a bf c' |

  % 23  C major
  c4 f8. g16 e8 d16 c b,8 c |
  d8 g, g16 f e d e8 c a16 g f e |
  f8 d b, g e16 d c8 d8. c32 d |

  % 26  Chromatic ascent
  g4~ g8 c' g4~ g8 a |
  a4~ a8 d' c'4~ c'8 g |
  c'4~ c'8 g a4 c' |

  % 29  G minor
  bf8 a g fs g c' a g |
  fs8 g~ g16 a g fs g4~ g8 ef |
  ef8 c' a fs g4 ef8 d |

  % 32  Inverted subject heads
  bf4 ef8. ef16 g8 a16 bf c'8 bf |
  g8 a16 bf c'8 bf ef4 e8 g |
  c4 f8. f16 d8 e16 f g8 a |
  bf8 c' a4 f8 d a, a |

  % 36  Stretto
  d8 f16 e f e f g a8 bf a4~ |
  a16 g f e f8 cs d8 f g e |
  e8 g e f g b, c a, |
  d4 a8. a16 f8 e16 d cs8 d |
  e8 a, a16 g f e f8 d bf16 a g f |
  g8 e cs a f16 e d8 e8. d32 e |

  % 42  Rising sequence
  d16 e f g bf4 ef16 f g a c'4 |
  a16 bf c' a fs8 d' g16 a bf c' bf4 |
  f16 g a bf a8 c' bf16 a g f e8 g |
  a4 g8 d a4 g |

  % 46  Augmentation
  f8 a d' a e4 cs' |
  d'16 c' bf a g8 a a8 g a d' |
  c'16 bf a g a g f e f4 d8 g |
  f4~ f8 a d'16 c' bf a bf8 d |
  d'4~ d'8 g e16 f g e a8 cs' |
  d'16 c' bf a f8 g g4~ g8 a |

  % 52  Final entry
  f8 e f d d' g e f |
  g8 a f d' bf4 d' |
  d'8 bf g a~ a d' cs'4 |

  % 55  Coda
  d'8 f bf a g4 c'8 g |
  d'4 bf8 a bf4 g |
  a8 f bf a g bf a4 |
  <d a d'>1\fermata |
}

pedal = {
  % 1  Exposition
  R1 |
  R1 |
  R1 |
  R1 |
  R1 |
  R1 |
  R1 |
  R1 |
  R1 |

  % 10  Link to the pedal answer
  R1 |
  R1 |
  R1 |

  % 13  Pedal answer
  a,4 d8. e16 c8 b,16 a, gs,8 a, |
  b,8 e, e16 d c b, c8 a, f16 e d c |
  d8 b, gs, e c16 b, a,8 b,8. a,32 b, |

  % 16  Chain of suspensions
  a,4 d g, c |
  f,4 bf, g, a, |
  d,4 g,~ g,8 bf, c a, |
  bf,4 r4 r2 |

  % 20  F major
  R1 |
  R1 |
  R1 |

  % 23  C major
  R1 |
  R1 |
  R1 |

  % 26  Chromatic ascent
  c2 cs |
  d2 ef |
  c4 a, d,2 |

  % 29  G minor
  g,4 d8. d16 bf,8 a,16 g, fs,8 g, |
  a,8 d, d16 c bf, a, bf,8 g, ef16 d c bf, |
  c8 a, fs, d bf,16 a, g,8 a,8. g,32 a, |

  % 32  Inverted subject heads
  g,4 r4 r2 |
  R1 |
  R1 |
  R1 |

  % 36  Stretto
  R1 |
  R1 |
  R1 |
  R1 |
  r2 d,4 g,8. g,16 |
  bf,8 a,16 g, a,8 f, d, bf, a,4 |

  % 42  Rising sequence
  bf,2 c |
  d4~ d8 d, ef,2 |
  f,2 g,4~ g,8 bf, |
  a,4 bf, a,2 |

  % 46  Augmentation
  d,2 a,4. a,8 |
  f,4 e,8 d, cs,4 d, |
  e,4 a, a,8 g, f, e, |
  f,4 d, bf,8 a, g, f, |
  g,4 e, cs, a, |
  f,8 e, d,4 e,4. d,16 e, |

  % 52  Final entry
  d,1~ |
  d,2 bf,4 g, |
  e,4 a, d a, |

  % 55  Coda
  bf,8 a, g, f, ef,4 c, |
  d,8 fs, g, d g,4 a,4 |
  d,1~ |
  d,1_\fermata |
}

% The page plan is independent of the music.
pagePlan = {
  \autoLineBreaksOff
  \autoPageBreaksOff
  s1*4 \break  s1*4 \break  s1*4 \break  s1*3 \pageBreak
  s1*4 \break  s1*4 \break  s1*4 \break  s1*4 \pageBreak
  s1*4 \break  s1*4 \break  s1*3 \break  s1*3 \pageBreak
  s1*3 \break  s1*3 \break  s1*3 \break  s1*4
}

organMusic = <<
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing.basic-distance = #13
  } <<
    \new Staff = "upper" \with {
      instrumentName = \markup \small "I"
      midiInstrument = "church organ"
    } <<
      \global
      \clef treble
      \new Voice = "Soprano" { \soprano }
      \new Voice = "Alto" { \alto }
      \new NullVoice { \tempo "Allegro moderato" 4 = 88 \pagePlan }
    >>
    \new Staff = "lower" \with {
      instrumentName = \markup \small "II"
      midiInstrument = "church organ"
    } <<
      \global
      \clef treble
      \new Voice = "Tenor" { \tenor }
    >>
  >>
  \new Staff = "pedals" \with {
    instrumentName = \markup \small "Ped."
    midiInstrument = "church organ"
  } <<
    \global
    \clef bass
    \new Voice = "Pedal" { \pedal \bar "|." }
  >>
>>

\score {
  \organMusic
  \layout {
    \context {
      \Score
      \override SpacingSpanner.uniform-stretching = ##t
      \override BarNumber.font-size = #-1
      \override BarNumber.break-visibility = ##(#f #f #t)
    }
  }
  \midi { }
}
