# Genkit Agents Workshop — Guide for AI Coding Agents

This repository teaches how to build **AI agents in Dart with
[Genkit](https://genkit.dev)** and run them either from a **Dart CLI**
(`packages/cli`) or embedded directly inside a **Flutter** app (`lib/`).

By default, both the CLI and the Flutter app inject **two Turin agents**:
1. **`foodFinder`** (`packages/agents/lib/src/food_finder/`) — finds restaurants
   and cafés in Turin using static local data (`searchTurinPlaces`).
2. **`cityRoutePlanner`** (`packages/agents/lib/src/city_route/`) — plans
   walking routes around Turin using static local data (`getTurinLandmarks`).

Extra example agents (`chat_assistant`, `travel_info`, `itinerary`, `booking`,
`trip_planner`) remain in `packages/agents/lib/src/` for later exercises.

## Skills

Two skills are installed under `.agents/skills/` (mirrored in `.claude/skills/`):

- **`developing-genkit-dart`** — official Genkit Dart 1.0 API reference. Load it
  before writing any Genkit code so you use the current 1.0 APIs.
- **`new-genkit-agent`** — step-by-step recipe for adding or extending an agent,
  tool or flow in `packages/agents` and wiring it into the CLI and Flutter app.

## Project structure

- **`packages/agents/`** — Pure-Dart Genkit package (web-safe, zero Flutter
  imports). Contains the agents/tools/schemas under `lib/src/`, the Genkit
  Developer UI entrypoint (`bin/dev_ui.dart`), and tests using a fake scripted
  model (`test/helpers/scripted_model.dart`).
- **`packages/cli/`** — Standalone Dart CLI package (`bin/cli.dart`) with
  `foodFinder` and `cityRoutePlanner` injected by default.
- **`lib/`** — Minimal Flutter app (no Clean Architecture, no l10n, no
  `go_router`, single-file `lib/theme.dart`):
  - `lib/main.dart` creates `WorkshopAgents(createGenkit(apiKey: apiKey))` and
    injects `foodFinder` and `cityRoutePlanner` into `AgentService`.
  - `lib/genkit/` bridges Genkit to the UI (`AgentService`, `AgentEvent`,
    `AgentId`, `mapGenkitError`).
  - `lib/ui/` holds `HomeScreen`, `AgentChatScreen`, `AgentChatCubit`, widgets,
    and `workshop_agents_ui.dart` (titles, icons, suggested prompts).

## Building agents with Genkit (`packages/agents`)

1. **Genkit Dart 1.0 APIs only.** Agents, sessions and interrupts live in
   `package:genkit/experimental.dart`. Check `developing-genkit-dart` for exact
   signatures.
2. **Define agents eagerly in `WorkshopAgents`** (`lib/src/workshop_agents.dart`),
   sub-agents before orchestrators — never as top-level `final` variables.
3. **Schemas** use schemantic `@Schema()` classes with `@Field(description:)`
   (the model reads those descriptions). Regenerate `*.g.dart` with
   `cd packages/agents && fvm dart run build_runner build` and commit them.
4. **Reliability defaults:** pass `use: [retry()]` on every `defineAgent` and
   `generate` call, and set `maxTurns` on agents with tools. End system prompts
   with `"Reply in plain text, without Markdown."` (the chat UI renders plain text).
5. **Web compatibility:** never import `dart:io`, `package:flutter`,
   `package:genkit/io.dart`, or `package:genkit/experimental_io.dart` under
   `packages/agents/lib/` (only `bin/` may import `dart:io`). Do not add
   `genkit_middleware` (1.0.2 fails under dart2js).
6. **Tests never call Gemini.** Use `packages/agents/test/helpers/scripted_model.dart`
   (`ai.defineModel`) to replay scripted text, tool calls, or JSON without an API key.

## Integrating an agent into the CLI & Flutter app

- **CLI** (`packages/cli/bin/cli.dart`): inject the agent into `runCli(...)` and
  add a menu entry calling `_runChat(...)`.
- **Flutter** (`lib/`):
  1. Inject the agent into `AgentService` (`lib/genkit/agent_service.dart`) from
     `lib/main.dart`.
  2. Add a value to `AgentId` (`lib/genkit/agent_event.dart`) and map it in
     `AgentService.startConversation`.
  3. Add title, icon, description and suggested prompts in
     `lib/ui/workshop_agents_ui.dart`.

## Conventions & commands

- Always run Dart/Flutter via **FVM** (`fvm flutter ...` / `fvm dart ...`).
- Never surface raw `e.toString()` in UI state — map errors with `mapGenkitError`.

| Task | Command |
|---|---|
| Install dependencies | `fvm flutter pub get` |
| Run CLI | `cd packages/cli && fvm dart run` |
| Open Genkit Developer UI | `cd packages/agents && npx genkit-cli start -- fvm dart run bin/dev_ui.dart` |
| Run Flutter app (Chrome) | `fvm flutter run -d chrome --dart-define-from-file=secrets.json` |
| Regenerate Genkit schemas | `cd packages/agents && fvm dart run build_runner build` |
| Format | `fvm dart format -l 100 .` |
| Analyze | `fvm flutter analyze --fatal-infos` |
| Test agents (no API key) | `cd packages/agents && fvm dart test` |
| Test Flutter app | `fvm flutter test` |
