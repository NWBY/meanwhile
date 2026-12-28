# Meanwhile

A small harbour that lives on your second monitor while Claude Code and Codex work.

![Greyhaven at sunset. Petrel surveys the reef while Kestrel signals a permission request.](docs/greyhaven.png)

This first build takes place in Greyhaven. The lighthouse sweeps the bay, gulls cross the headland and a ferry runs between islands. Start a coding conversation and a research ship leaves the quay. Three separate voyages with tool activity chart the reef, opening a shorter ferry route.

## Take a look

Open `build/Meanwhile.app` on a Mac with a local build. Click **Demo voyage** or press **D**. Over the next 32 seconds Petrel and Kestrel leave port, survey the coast, signal a permission request and return. The demo repeats. Its discoveries stay separate from the real chart.

**F** toggles full screen. **Still water** freezes ambient motion while ships continue to track activity. A real event ends the demo. You can also start directly in demo mode with `build/meanwhile --demo`.

## Connect your agents

Keep the app in its intended location before connecting. Hooks refer to the absolute path of the executable that installed them.

1. Open **Connections** and select **Claude Code** or **Codex**.
2. Review the settings file and command, then click **Connect**. This adds user-level hooks across your local projects.
3. For Codex, review and trust the commands in its Hooks settings or the CLI's `/hooks` menu. Existing policy still applies.
4. Send a normal prompt in a new local session. Return to **Back to fleet** to watch the ship. Approve any requests in your coding tool.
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
- The window listens on a local Unix socket at `~/.meanwhile/fleet.sock`. This directory also holds a lock and the `reef-v1` count. Use the same absolute `MEANWHILE_HOME` for the window and hook processes to isolate another harbour. No account or network service is required.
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
build/meanwhile --preview build/desktop.png
```

The postcard contains the scene alone. The preview uses Blood's native offscreen renderer and includes the window controls. Neither command installs hooks.

## Inside the project

All application and packaging code is Blood. The only direct packages are Blood's `ui`, `image` and `noise`. The first-party UI package supplies its native platform host. The standard library handles JSON, filesystem operations, IPC, clocks, hashing and tests.

| Files | Responsibility |
| --- | --- |
| `fleet.blood` | Ship identity, voyage transitions and survey progress |
| `hooks.blood`, `settings.blood` | Local event transport and reversible configuration |
| `paint.blood`, `coast.blood`, `harbour.blood` | Procedural scenery, light, water and ship animation |
| `desktop.blood`, `main.blood` | Window, controls, demo, persistence and CLI |
| `bundle.blood` | Mac application bundle and icon |

The next milestone is to verify each host's live event sequence and measure resource use over a working day. Weather-driven routes, a persistent almanac and an orbital view are future work.
