# Metalwork & Hardware Guide · ARA 4953

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4953/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4953/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Metalwork & Hardware Guide logo">

**Interactive metalwork & hardware guide with educational guidance, myths and truths and FAQs.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Interactive metalwork & hardware guide with educational guidance, myths and truths and FAQs. The demo is offline and deterministic: same input, same output, every time.

- Teach the first buildable step, not the whole room: beginners learn by finishing one joint well, with the guide open beside the bench.
- Hardware fails at the screw, not the handle: match screw length to material thickness, pre-drill hardwood, and test one hinge on scrap before the door.
- Progress is information, not pressure: a slower workshop week is data for the plan, and curing time and rest for hands and eyes come before speed to delivery.
- Everything stays on this device: export a local JSON backup you control; nothing about your home, floor plans, home photos or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:49530> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Topics to learn (hardware pieces)** = `12.0`
- **Topics already covered** = `3.0`
- **Topics per week** = `1.0`
- **Weeks of study** = `6.0`

Outputs:

- **Topics left**: `9.0`
- **Needed per week**: `1.5`
- **Projected covered**: `9.0`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara4953 demo
Metalwork & Hardware Guide
{"agent": "ara4953", "name": "Metalwork & Hardware Guide", "inputs": [12.0, 3.0, 1.0, 6.0], "result": [9.0, 1.5, 9.0, 25.0]}
$ ./bin/ara4953 calculate 12.0 3.0 1.0 6.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4953","port":49530}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your floor plans and home photos never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device, and floor plans and home photos stay on this device only. Respect design copyright; use commercial plans under their licence. Structural, electrical and gas work belongs to licensed professionals. Hardware fails at the screw, not the handle: match screw length to material thickness, pre-drill hardwood, and test one hinge on scrap before the door.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (49xx · Design, Objects & Interiors).
