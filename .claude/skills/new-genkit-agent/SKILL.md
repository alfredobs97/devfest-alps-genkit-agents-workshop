---
name: new-genkit-agent
description: >-
  Adds a new Genkit agent (or flow) to this workshop end to end: define it in
  packages/agents, test it with the scripted fake model, and wire it into the
  CLI and Flutter app. Use when asked to "add an agent", "add a tool to an
  agent", "add a flow", or to extend the workshop.
---

# Add a Genkit agent to the workshop

Agents live in `packages/agents/` (pure Dart, web-safe) and can be run from
the CLI package (`packages/cli/bin/cli.dart`), the Genkit Developer UI
(`packages/agents/bin/dev_ui.dart`), or directly inside the Flutter app (`lib/`).

Load the `developing-genkit-dart` skill for Genkit 1.0 API details. Its
`references/agents*.md` files are the source of truth.

## 1. Define it in `packages/agents`

1. Create `packages/agents/lib/src/<name>/`.
2. Add schemas in `<name>_schemas.dart`:
   - Use `@Schema()` abstract classes prefixed with `$`, and give every field
     a `@Field(description:)`. The model reads those descriptions.
   - Add `part '<name>_schemas.g.dart';`, then run
     `cd packages/agents && fvm dart run build_runner build`.
   - Commit the generated `.g.dart` files.
3. Put tools in `<name>_tools.dart` as `defineXTool(Genkit ai)` functions:
   - A tool's `description` decides **when** the model calls it.
   - Use static/mock data unless the user asks for a real API.
   - To pause for the user, return `.interrupt({...details})` and read
     `ctx.resumed` when the tool is restarted. See `booking/booking_tools.dart`.
4. Put the agent in `<name>_agent.dart` as `defineXAgent(Genkit ai)`:
   - Always set `use: [retry()]`.
   - Set `maxTurns` when the agent has tools.
   - Use `store: InMemorySessionStore()` for session memory.
   - End the system prompt with `"Reply in plain text, without Markdown."`
     because the chat renders plain text.
5. Register it in `lib/src/workshop_agents.dart` (sub-agents before
   orchestrators) and export any schemas/constants needed in `lib/agents.dart`.

**Never import `dart:io`, `package:flutter`, `package:genkit/io.dart` or
`package:genkit/experimental_io.dart` under `packages/agents/lib/`.**

## 2. Test it with the scripted model (no API key)

Add `packages/agents/test/<name>_test.dart` using
`test/helpers/scripted_model.dart` (`food_finder_agent_test.dart` and
`city_route_agent_test.dart` are concise examples).

## 3. Wire it into the CLI & Flutter app

### CLI (`packages/cli/bin/cli.dart`)

Inject the new agent into `runCli(...)` and add a menu entry calling
`_runChat(...)`.

### Flutter (`lib/`)

The generic `AgentChatScreen` already handles streaming text, tool chips and
delegations:

1. Inject the agent into `AgentService` (`lib/genkit/agent_service.dart`) from
   `lib/main.dart`.
2. Add a value to `AgentId` (`lib/genkit/agent_event.dart`) and map it in
   `AgentService.startConversation`.
3. Add its title, description, icon and suggested prompts in
   `lib/ui/workshop_agents_ui.dart` (`HomeScreen` renders all `AgentId.values`
   automatically).

## 4. Verify

- [ ] `fvm dart format -l 100 .`
- [ ] `fvm flutter analyze --fatal-infos`
- [ ] `cd packages/agents && fvm dart test`
- [ ] `fvm flutter test`
- [ ] Optional: try it in the CLI (`cd packages/cli && fvm dart run`) or Genkit
      Developer UI (`cd packages/agents && npx genkit-cli start -- fvm dart run bin/dev_ui.dart`).
