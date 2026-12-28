# Meanwhile

A fictional planet to watch on your second monitor while Claude Code and Codex work. Meanwhile opens in orbit around **Orra**, with 128 countries, 1,152 cities including capitals and 11,136 towns.

![Orra seen from orbit, with lights on the night side, a searchable atlas and two agent links.](docs/planet.png)

## Explore the world

Open `build/Meanwhile.app` on a Mac with a local build. The planet takes a few seconds to generate on first opening each session.

- Drag or use the arrow keys to turn the globe. Scroll or use **+** and **−** to zoom. **Orbit** returns to the rotating world view.
- Click a marker to inspect a place, or click a label to move closer. Capitals appear first, followed by other cities at 1.65× and towns at 3.4×. Click land between markers to select a nearby settlement in that country.
- Toggle **Borders** for a political map. Uppercase map labels name countries at their capitals. Choose **Countries** to browse the directory, then **All places** to see every settlement in the selected country.
- Search by the beginning of a country, city or town name. Try `Faran`, `Fenelton` or `Greyhaven`. **Explore** jumps to a place in another country.
- **Next flight** centres the camera on one of 512 scheduled flights. **Destination** takes you to the arrival city.
- **F** toggles full screen. **Pause** freezes the planet, clouds, flights and ambient animation. Agent events still arrive.

![The political map around the port of Greyhaven in Faran.](docs/atlas.png)

Orra is generated locally from fixed seeds. Its terrain, national borders, names and populations are stable between launches. Local solar time, daylight, moving cloud cover, flights and agent links change while the app runs. There is no population growth or political simulation yet. A new session restarts the planetary clock.

## Watch agents from orbit

Click **Demo voyage** or press **D**. Two research vessels light up links between Greyhaven and partner settlements in other countries. Click a vessel in the footer to visit its partner. Amber marks a recent permission request. The links represent communications with the team abroad. They do not plot shipping routes.

**Greyhaven** opens the port's animated close-up. The lighthouse sweeps the bay, gulls cross the headland and a ferry runs between islands. Three separate voyages with tool activity chart the reef, opening a shorter ferry route. Choose **World** to return to your previous view. Greyhaven is the first place with its own local scene.

![Greyhaven at sunset. Petrel surveys the reef while Kestrel signals a permission request.](docs/greyhaven.png)

The demo repeats every 32 seconds. Its discoveries stay separate from the real chart. A real event ends the demo. You can also start directly in demo mode with `build/meanwhile --demo`.

## Connect your agents

Keep the app in its intended location before connecting. Hooks refer to the absolute path of the executable that installed them.

1. Open **Connections** and select **Claude Code** or **Codex**.
2. Review the settings file and command, then click **Connect**. This adds user-level hooks across your local projects.
3. For Codex, review and trust the commands in its Hooks settings or the CLI's `/hooks` menu. Existing policy still applies.
4. Send a normal prompt in a new local session. Select **Back** to watch the ship. Approve any requests in your coding tool.
5. Before moving or removing the app, open the same panel and choose **Disconnect**.

You can use the standalone executable instead. Use the same executable to connect and disconnect. The CLI commands write settings immediately.

```sh
build/meanwhile connect claude
build/meanwhile connect codex
build/meanwhile
```

```sh
build/meanwhile disconnect claude
build/meanwhile disconnect codex
```

The installer merges [Claude Code hooks](https://code.claude.com/docs/en/hooks) into `~/.claude/settings.json` and [Codex hooks](https://learn.chatgpt.com/docs/hooks) into `~/.codex/hooks.json`. It honours `CLAUDE_CONFIG_DIR` and `CODEX_HOME` in its own environment. For a custom profile launch from the same shell as your agent. Changes can reformat JSON. The installer refuses invalid JSON, symlinked settings files and conflicting Meanwhile commands. A moved or manually edited command may need manual removal.

### How to read the harbour

| Signal | Result |
| --- | --- |
| `UserPromptSubmit` | The conversation's vessel sets sail. |
| `PostToolUse` | The first observed tool result per turn charts one area, up to three. |
| `PermissionRequest` | An amber diamond marks a recent request. The host may have already resolved it. |
| `Stop` | The ship heads home. A returned ship makes no claim about test results. |
| `Interrupt` or Claude's `StopFailure` | The ship is recalled. |
| Three minutes of silence during a voyage | The status shows when the last event arrived. |

Six conversations fit in the harbour. When it's full, a new conversation can take the oldest inactive berth. Ships are session-local. Only the reef survey count survives a restart.

### Local data and limits

- The `--hook` entry point reads the provider's JSON from standard input, up to 4 MiB. This can include private code and prompts. It extracts the provider, event kind and locally hashed session and turn identifiers. It never opens transcripts or saves the input. It replies with an empty JSON object.
- The window listens on a local Unix socket at `~/.meanwhile/fleet.sock`. This directory also holds a lock and the `reef-v1` count. Use the same absolute `MEANWHILE_HOME` for the window and hook processes to isolate another instance. No account or network service is required.
- Delivery is best effort. Events sent while the window is closed are discarded. Background hooks can arrive late. Missing turn IDs limit how well the fleet can distinguish duplicate and overlapping voyages.
- Development checks cover synthetic payloads, native window controls, real Unix sockets and disposable settings files. Live client compatibility still needs testing. The first build targets local interactive sessions on Apple Silicon.

## Build from source

Use [Blood 0.0.26](https://github.com/anomalyco/blood/releases/tag/v0.0.26), macOS 15 or later on Apple Silicon, and a Clang toolchain with C23 and `#embed` support for Blood's [native UI package](https://github.com/anomalyco/blood/tree/v0.0.26/pkg/ui). With older Apple Command Line Tools, this project was verified using Homebrew LLVM 21.

```sh
# Only when using a local compiler in .tools
export PATH="$PWD/.tools:$PATH"

# Only when using Homebrew LLVM 21
export BLOOD_CC="$(brew --prefix llvm@21)/bin/clang"
export SDKROOT="$(xcrun --show-sdk-path)"

blood pkg fetch
blood check
blood lint
blood test
mkdir -p build
blood build -o build/meanwhile
blood run meanwhile.bundle.main
codesign --force --sign - build/Meanwhile.app
open build/Meanwhile.app
```

Local ad-hoc signing is for development. The app has no distribution signature or notarisation. Rebuild the bundle after changing the executable.

### Inspect a frame

```sh
build/meanwhile --postcard build/harbour.png
build/meanwhile --preview build/planet.png
build/meanwhile --preview-borders build/atlas.png
build/meanwhile --preview-harbour build/greyhaven.png
```

The postcard contains the harbour alone. The previews use Blood's native offscreen renderer and include the app controls. None of these commands install hooks.

## Inside the project

All application and packaging code is Blood. The only direct packages are Blood's `ui`, `image` and `noise`. The first-party UI package supplies its native platform host. The standard library handles JSON, filesystem operations, IPC, clocks, hashing and tests.

| Files | Responsibility |
| --- | --- |
| `world.blood`, `terrain.blood` | Spherical terrain, borders, place names and population |
| `orbit.blood`, `traffic.blood` | Projection, lighting, picking, labels, flights and agent links |
| `atlas.blood` | Globe controls, directory and inspection panel |
| `fleet.blood` | Ship identity, voyage transitions and survey progress |
| `hooks.blood`, `settings.blood` | Local event transport and reversible configuration |
| `paint.blood`, `coast.blood`, `harbour.blood` | Procedural scenery, light, water and ship animation |
| `desktop.blood`, `main.blood` | Window, controls, demo, persistence and CLI |
| `bundle.blood` | Mac application bundle and icon |

The next milestone is to verify each host's live event sequence and measure resource use over a working day. Weather-driven routes and a persistent almanac are future work.
