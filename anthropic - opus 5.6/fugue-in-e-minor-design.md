# Fugue in E minor, for organ: design

**Organ (two manual staves + pedal) · four voices · 4/4 · E minor, ending on E major (Picardy third) · 62 bars · Allegro moderato, ♩ = 76 · about 3 minutes 20 seconds**

Files in D:\AI\Music\Composition: `fugue-in-e-minor.ly` and `compile-fugue-in-e-minor.bat`. PDF and MIDI (one track per voice) are in `output\pdf`.

**Second edition with courtesy accidentals:** `fugue-in-e-minor-courtesy-accidentals.ly` (PDF of the same name in `output\pdf`). Same notes and layout, plus 34 courtesy accidentals in parentheses, entered with `?`. It is a separate copy, so any change to the music must be made in both `.ly` files. The rule: mark a note altered in the bar before (same voice, or same staff and octave), or altered in another octave or on another staff in the same bar or within a beat. The D naturals ending the stretto entries in bars 45 (tenor) and 46 (alto) are also marked, because the other complete E minor entries have D sharp there.

## Thematic material

**Subject** (soprano, bars 1–3)

```lilypond
r8 e'8 b' g' c''4. b'16 a' | b'16 a' g' fis' e'8 e''8~ e''16 d'' c'' b' a'8 d''8~ | d''16 c'' b' a' g'8 c''8~ c''16 b' a' g' fis' e' dis' fis' | e'4
```

A rising head (E–B–G–C), then a tied sequence through the circle of fifths: Em – Am – D – G – C – F♯ø – B – Em. That sequence is what makes the strettos possible.

**Answer:** tonal. E–B is answered by B–E; the rest is a real transposition to B minor.

**Countersubject 1** (soprano, bars 4–6): sixteenths wherever the subject has eighths. Invertible at the octave.

**Countersubject 2** (soprano, bars 8–10): a slow syncopated chain of suspensions.

**Inverted subject** (alto, bar 34, in C major): `r8 g'8 c' e' b4. c'16 d' | c' d' e' f' g'8 g8~ …`

## Plan

| Bars | Section | Key | Entries |
|---|---|---|---|
| 1–13 | Exposition (codetta in bar 7) | E minor – B minor – E minor – B minor | S 1, A 4, T 8, P 11 |
| 14–17 | Episode 1: soprano and tenor in imitation, falling fifths | → G major | |
| 18–23 | Middle entries, manuals only | G major, D major | S 18, A 21 |
| 24–27 | Episode 2: chromatic sequence over a falling tenor | → A minor | |
| 28–30 | Middle entry | A minor | P 28 |
| 31–33 | Episode 3: soprano falls, pedal rises | → C major | |
| 34–38 | Inverted subject in stretto, one bar apart | C major | A 34, S 35, P 36 |
| 39–42 | Episode 4: varied return of Episode 2 over a lament bass; cadence with trill | → E minor | |
| 43–47 | Stretto, one bar apart, in four octaves | E minor | T 43, A 44, P 45, S 46 (peak c‴) |
| 48–51 | Rising stretto of heads, half a bar apart | rising by step from E to E | T, S, A, S, A, S, A, S |
| 52–54 | Dominant pedal | V | |
| 55–57 | Last entry, both countersubjects above | E minor | P 55 |
| 58–62 | Coda over a tonic pedal; chromatic fall in the alto (bar 60) | E minor → E major | |

## Stretto combinations tested on the subject

| Combination | Result |
|---|---|
| At the octave, one bar later (two, three or four voices) | clean; only the last beat needs adjusting. Used at 43 |
| Inversion at the octave, one bar later (three voices) | clean; the final note becomes E instead of G. Used at 34 |
| A second higher, half a bar later | clean. Used for the heads at 48 |
| A seventh higher, five eighths later | nearly clean; not used |

## Checks

- Counterpoint checked by script: no consecutive fifths or octaves between any two voices, no voice crossings. A few direct fifths between upper voices and one direct octave (bar 56, soprano and tenor) remain.
- Playability: no moment needs a stretch over a ninth in both hands. The alto is printed on the lower staff where the left hand must take it. Pedal range C–b.
- MIDI re-read and matched to the composing data note for note. Trills are written out in the MIDI only.
- House style kept: `\simultaneous { }` instead of double angle brackets, absolute pitches, compiled with LilyPond 2.26 without warnings.

**Not done:** no entry added to compositions.csv; no audio rendered.
