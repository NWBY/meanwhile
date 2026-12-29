# Contributing to Meanwhile

Meanwhile runs on Blood 0.0.26. Start with the [Mac build instructions](README.md#build-from-source). All application code lives in the `meanwhile` namespace. The separate `meanwhile.bundle` entry point builds the icon and app.

## A first change

Use a new branch. Keep the change, a deterministic test and a small explanation together. Use `*_tests.blood` for helpers that only exist during tests. The standalone build excludes those files.

1. Pick a state owner. For example, put a new national research measure on `Government`, and update it from the annual council in `politics.blood`.
2. Choose the order explicitly. `Society.advance` in `economy.blood` advances weather, industry, harvests, markets, labour, migration and the census before annual project spending, government and diplomacy. Avoid double-counting a resident or taking resources already reserved by another phase.
3. Keep permanent effects deterministic. Choose event parameters from the saved seed, calendar and established IDs. Derive motion from the display clock. Keep paths, prompts and tool contents out of both.
4. Emit a `Story` using stable IDs. Add the corresponding entry to the Chronicle and test historical replay. A company slot can be reused. Use its registration for identity. Store any numeric outcome that must keep its original meaning.
5. Keep new persistent fields serialisable. If old inputs would produce different results, introduce a migration boundary and invalidate old checkpoints. Add a migration fixture, a save and reopen check, and a check of the edition before the first new effect.
6. Prepare expensive lookups in the worker. The window receives a snapshot with a news delta. Draw only the current page. Test both the 944 × 656 compact layout and the 1180 × 830 default.

The packed archives use Blood's positional `bind.Pack` encoding. If a checkpoint changes field layout, enum order or meaning, bump `VOLUME_FORMAT` in `checkpoint.blood` so stale caches rebuild from the journal. The compressed journal has its own permanent v7 layout in `journal_pages.blood`. Keep its reader and the field order of `Dispatch`, `Grant` and `InputPage` stable when adding a new format.

## Verification

```sh
blood pkg fetch
blood check main.blood
blood lint main.blood
blood test --release
mkdir -p build
blood build -o build/meanwhile
build/meanwhile --verify-performance
build/meanwhile --study-checkpoints
build/meanwhile --study-projects
build/meanwhile --simulate 100
```

The explicit entry point matters on this toolchain. A bare package check also traverses unused class-builder helpers in the first-party objc package that Blood refuses in external dependencies. Check the app entry point, run the release suite and build the bundle. The native socket test needs access to temporary Unix sockets.

For visual changes regenerate the appropriate `--preview` files and inspect text, window bounds and compact views. For an isolated desktop test, use `/usr/bin/time -l build/meanwhile --soak 60`. It opens a temporary demonstration world and removes it on exit. Use 28800 seconds for a full workday on a dedicated Mac. Record CPU time, peak memory, frame costs, and changes in energy impact while visible, minimised and using Eco. The overnight test should repeatedly exercise pause, resume and time travel.

## Verify real clients

Use disposable agent profiles with `CLAUDE_CONFIG_DIR` and `CODEX_HOME` and a separate absolute `MEANWHILE_HOME`. Launch Meanwhile and the clients from the same configured shell. Review connections using the app. Trust the Codex commands in that test profile. Use only a scratch Git checkout. Verify a chat-only turn, several tools in one turn, a permission request, an interruption, and identical checkouts across providers. Quit Meanwhile, run one more tool turn, reopen and confirm it appears once. Disconnect the test profiles before moving the binary. Keep private agent data out of issues.

## Release

The verification workflow runs on an Apple Silicon macOS runner. The manual release workflow uses a dedicated Mac labelled `meanwhile-release` on the protected `main` branch. Set the GitHub environment `release` to require review. Limit the signing runner to this trusted workflow. Install the pinned compiler and Homebrew LLVM 21 on that Mac. Use a Developer ID Application identity in its keychain and an existing notarytool keychain profile. Set the environment variables `DEVELOPER_ID_APPLICATION` and `NOTARY_PROFILE` in GitHub's environment variables section to the identity and profile names. Keep certificates and credentials off the repository.

The release job submits a signed zip to Apple, checks the result, staples and validates the ticket and produces a downloadable workflow artifact. It does not publish a GitHub release. Ordinary verification uses an ad-hoc signature and sends nothing to Apple.

## Platform investigation

The locked Blood UI package ships native sources for AppKit and Metal, Linux Wayland or X11 with Vulkan, and Windows Win32 with Direct3D. The application currently builds for Apple Silicon macOS. The status button and visibility queries in `menubar.blood` use AppKit through Blood's objc package. A Linux port needs a separate host binding and build target, a native status implementation or a supported fallback, and testing of Unix sockets and file locks. Windows also needs a replacement for Unix socket paths, shell quoting, profile resolution and app packaging. Keep those adapters outside the simulation. First run the same seeded replay comparisons and then the UI and hook suites on each target before claiming support.
