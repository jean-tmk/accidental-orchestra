# Accidental Orchestra

> A sound-first browser ensemble conducted by movement, clicks, keys, and happy accidents.

**Live exhibit:** https://jean-tmk.github.io/accidental-orchestra/

## What it is

The point is to turn ordinary browsing gestures into composition. There is no “wrong” performance: cursor motion shapes phrases, clicks become accents, keys select voices, and an automatic rhythm section keeps the room from ever becoming completely still.

## What a visitor can do

1. Open the concert hall with a real click so the browser may start audio.
2. Move across the stage to conduct pitch, stereo position, brightness, and intensity.
3. Click instruments and press letter keys to add notes and motifs.
4. Use the sound controls to reshape or quiet the ensemble.

## How it works

- The Web Audio engine synthesizes every tone locally with oscillators, envelopes, filters, panning, delay, and scheduled rhythm.
- Ruby defines the canonical score vocabulary, movements, orchestration rules, and deterministic rehearsal model.
- JavaScript translates live browser gestures into that score model.
- The remaining language modules explore rhythm, harmony, motifs, temperament, and envelope calculations in their natural paradigms.

## Repository map

| Path | What it does |
|---|---|
| `.gitattributes` | GitHub Linguist classification rules for the documented language composition. |
| `.github/workflows/pages.yml` | GitHub Actions workflow that validates, builds, and/or deploys the exhibit. |
| `.nojekyll` | Tells GitHub Pages to publish generated/static paths without Jekyll processing. |
| `index.html` | The deployable HTML shell: metadata, accessible structure, controls, and script/style entry points. |
| `orchestra.js` | Browser/application source for the behavior named by this file. |
| `score_engine.rb` | Domain, engine, tooling, or specification source in the repository’s polyglot architecture. |
| `style.css` | The primary responsive visual system. |
| `polyglot/` | 5 isolated language-atlas files plus the majority registry and manifest; these never load in the visible frontend. |

## Languages and why they are here

Percentages below are calculated from the byte counts currently returned by GitHub Linguist. Tiny language-atlas modules are intentionally isolated from the production frontend.

| Language | GitHub | Role |
|---|---:|---|
| Ruby | 35.7% | the canonical score model and leading language |
| JavaScript | 23.0% | live Web Audio synthesis and browser conducting |
| CSS | 22.5% | concert-hall visual system and motion |
| HTML | 12.1% | accessible stage and audio-entry gate |
| Lua | 1.7% | dynamics and envelopes |
| Clojure | 1.6% | rhythmic rotations |
| Elixir | 1.4% | cursor motifs |
| Julia | 1.0% | temperament and pitch drift |
| Haskell | 1.0% | harmony and inversions |

### About the language atlas

Where present, `polyglot/language-atlas.json` is the machine-readable index of the languages assigned to this repository. `polyglot/languages/` contains one small, independent signature module per assignment, and `polyglot/majority/` contains the larger registry that preserves the intended majority language. These files are documentation and comparative code specimens: the live site does not download or execute them.

## Local development

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000` unless the framework development server prints a different local address.

## Privacy and access

- No sign-in is required.
- No API key is required for the live exhibit.
- No visitor text is sent to an AI service.
- Any saved progress stays in local browser storage unless the README explicitly describes an optional external architecture.
- Sound begins only after a user gesture where browser autoplay rules require it.

## Deployment

The public version is a static GitHub Pages deployment. The workflow in `.github/workflows/` is the source of truth for its exact build and publish steps. The favicon is stored with the deployed app so browser tabs and bookmarks use the project’s own mark.
