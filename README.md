# Accidental Orchestra

A sound-first browser ensemble conducted by cursor movement, stage clicks, keyboard letters, and automatic percussion. Every note is synthesized locally with the Web Audio API; the project does not use prerecorded audio, microphones, uploads, accounts, or tracking.

## Audio behavior

The opening button creates and resumes the `AudioContext` from a trusted user gesture. This is required by Safari, iOS, Chrome, and other browsers with autoplay protection. The hall exposes an unmistakable `AUDIO / LIVE` status after the context reaches its running state, plus a second unlock button inside the stage if the opening gesture is interrupted.

## Polyglot score

- Ruby defines the canonical score vocabulary, movements, gestures, room acoustics, transitions, and orchestration rules.
- JavaScript adapts that model to live Web Audio synthesis and browser interaction.
- CSS and HTML build the visual concert hall.
- Lua models dynamics and envelopes.
- Clojure models rhythmic rotations.
- Haskell models harmony and inversions.
- Elixir models cursor motifs.
- Julia models temperament and pitch drift.

The Ruby command-line score generator can produce a deterministic rehearsal program:

```sh
ruby score_engine.rb 2026
```

Open `index.html` or visit the GitHub Pages deployment to perform.
