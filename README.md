# Genkit Agents Workshop · Turin

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.47.8-02569B?logo=flutter)](.fvmrc)
[![Genkit Dart](https://img.shields.io/badge/Genkit%20Dart-1.0-FFA000)](https://pub.dev/packages/genkit)

Learn to build **AI agents in Dart with [Genkit](https://genkit.dev)**. The
agents live in a pure-Dart package (`packages/agents`) and are injected by
default into both a **Dart CLI** (`packages/cli`) and a **Flutter app** (`lib/`).

### Branches

- **`main`** — minimal starter scaffold: both Turin agents wired into the CLI
  and Flutter app, **without tools yet** (start here to code along).
- **`solution`** — completed workshop state with static Turin tools
  (`searchTurinPlaces`, `getTurinLandmarks`), `schemantic` schemas, and tests.

### Default agents (Turin)

| # | Agent | What it does | Code |
|---|---|---|---|
| 1 | **Food & coffee finder** | Recommends restaurants and cafés in Turin via `searchTurinPlaces` | [`food_finder/`](packages/agents/lib/src/food_finder) |
| 2 | **City route planner** | Plans walking routes around Turin via `getTurinLandmarks` | [`city_route/`](packages/agents/lib/src/city_route) |

Extra example agents (chat memory, weather/currency tools, structured-output
itinerary flow, human-in-the-loop flight booking, and multi-agent trip planner)
are also kept in [`packages/agents/lib/src/`](packages/agents/lib/src) for later
workshop exercises.

## Quick start

You need [FVM](https://fvm.app), a [Gemini API key](https://aistudio.google.com/apikey)
(free tier is enough), and optionally Node.js 22+ for the Genkit Developer UI.

```bash
fvm install && fvm flutter pub get
```

### Option A — Run the CLI (`packages/cli`)

```bash
export GEMINI_API_KEY=<your key>
cd packages/cli
fvm dart run
```

### Option B — Inspect traces in the Genkit Developer UI

```bash
export GEMINI_API_KEY=<your key>
cd packages/agents
npx genkit-cli start -- fvm dart run bin/dev_ui.dart
# → http://localhost:4000
```

### Option C — Run the Flutter app

```bash
cp secrets.example.json secrets.json      # paste your Gemini API key into it
fvm flutter run -d chrome --dart-define-from-file=secrets.json
```

In VS Code, you can also launch **Workshop: Chrome** or **Workshop: macOS**
from `.vscode/launch.json`.

> ⚠️ **Security note:** running Genkit directly inside the Flutter app embeds
> the Gemini API key in the client build. That is great for a local workshop,
> but **never** ship an API key in a published app — in production, host your
> Genkit agents on a backend (e.g. Dart + `genkit_shelf`) or use Firebase AI
> Logic.

## Project structure

One shared agents package (`packages/agents`) injected into two clients: the
Dart CLI (`packages/cli`) and the Flutter app (`lib/`).

```
packages/agents/              Pure-Dart Genkit package (no Flutter)
├── lib/src/
│   ├── genkit_factory.dart   Creates the Genkit instance + Gemini plugin
│   ├── workshop_agents.dart  Registers all agents & flows once
│   ├── food_finder/          Default agent 1: Turin restaurants & cafés
│   ├── city_route/           Default agent 2: Turin walking route planner
│   └── ...                   Extra workshop examples (booking, trip_planner, etc.)
├── bin/dev_ui.dart           Genkit Developer UI entrypoint
└── test/                     Tests with a fake scripted model (no API key)

packages/cli/                 Dart CLI package with foodFinder & cityRoutePlanner injected
└── bin/cli.dart

lib/                          Flutter app with foodFinder & cityRoutePlanner injected
├── main.dart                 Creates WorkshopAgents and injects the 2 default agents
├── app.dart                  MaterialApp + RepositoryProvider<AgentService>
├── theme.dart                Minimal Material 3 light/dark theme
├── genkit/                   AgentService, AgentEvent, mapGenkitError
└── ui/                       HomeScreen, AgentChatScreen, AgentChatCubit & widgets
```

```mermaid
flowchart LR
  cli["packages/cli (Dart CLI)"] --> agents
  devui["packages/agents/bin/dev_ui.dart (Dev UI)"] --> agents
  app["lib/ (Flutter app)"] --> agents["packages/agents (Genkit · pure Dart)"]
  agents --> gemini(("Gemini API"))
```

## Using AI coding agents in the workshop

This repo includes a short [`AGENTS.md`](AGENTS.md) and two skills under
`.agents/skills/` (also in `.claude/skills/`):

- **`developing-genkit-dart`** — official Genkit Dart 1.0 API reference.
- **`new-genkit-agent`** — recipe for adding an agent, tool or flow in
  `packages/agents` and wiring it into the CLI and Flutter app.

## Useful commands

| Task | Command |
|---|---|
| Install dependencies | `fvm flutter pub get` |
| Run CLI | `cd packages/cli && fvm dart run` |
| Open Genkit Developer UI | `cd packages/agents && npx genkit-cli start -- fvm dart run bin/dev_ui.dart` |
| Run Flutter app (Chrome) | `fvm flutter run -d chrome --dart-define-from-file=secrets.json` |
| Test agents (no API key) | `cd packages/agents && fvm dart test` |
| Test Flutter app | `fvm flutter test` |
| Regenerate Genkit schemas | `cd packages/agents && fvm dart run build_runner build` |
| Format & analyze | `fvm dart format -l 100 . && fvm flutter analyze --fatal-infos` |

## License

[MIT](LICENSE)
