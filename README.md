# Genkit Agents Workshop · DevFest Alps (Turin)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.47.8-02569B?logo=flutter)](.fvmrc)
[![Genkit Dart](https://img.shields.io/badge/Genkit%20Dart-1.0-FFA000)](https://pub.dev/packages/genkit)

Learn to build **AI agents in Dart with [Genkit](https://genkit.dev)**. The
agents live in a pure-Dart package (`packages/agents`) and are injected by
default into both a **Dart CLI** (`packages/cli`) and a **Flutter app** (`lib/`).

### Branches

- **`main`** — minimal starter scaffold: both Turin agents wired into the CLI
  and Flutter app, **without tools yet** (start here to code along).
- **`prod`** — completed workshop state with static Turin tools
  (`searchTurinPlaces`, `getTurinLandmarks`), `schemantic` schemas, and tests.

### Default agents (Turin)

| # | Agent | What it does | Code |
|---|---|---|---|
| 1 | **Food & coffee finder** | Recommends restaurants and cafés in Turin | [`food_finder/`](packages/agents/lib/src/food_finder) |
| 2 | **City route planner** | Plans walking routes around Turin | [`city_route/`](packages/agents/lib/src/city_route) |

## Quick start

You need [FVM](https://fvm.app) and a
[Gemini API key](https://aistudio.google.com/apikey) (free tier is enough).

```bash
fvm install && fvm flutter pub get
cp secrets.example.json secrets.json      # paste your Gemini API key into it
```

### Option A — Run the CLI (`packages/cli`)

Reads `GEMINI_API_KEY` from the environment or automatically from `secrets.json`:

```bash
cd packages/cli
fvm dart run
```

### Option B — Run the Flutter app

```bash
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
│   ├── workshop_agents.dart  Registers the agents once
│   ├── food_finder/          Agent 1: Turin restaurants & cafés
│   └── city_route/           Agent 2: Turin walking route planner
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
| Run Flutter app (Chrome) | `fvm flutter run -d chrome --dart-define-from-file=secrets.json` |
| Test agents (no API key) | `cd packages/agents && fvm dart test` |
| Test Flutter app | `fvm flutter test` |
| Regenerate Genkit schemas | `cd packages/agents && fvm dart run build_runner build` |
| Format & analyze | `fvm dart format -l 100 . && fvm flutter analyze --fatal-infos` |

## License

[MIT](LICENSE)
