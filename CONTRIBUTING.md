# Contributing to Meanwhile

Meanwhile runs on Blood 0.0.26. Start with the [Mac build instructions](README.md#build-from-source). All application code lives in the `meanwhile` namespace. The separate `meanwhile.bundle` entry point builds the icon and app.

## A first change

Use a new branch. Keep the change, a deterministic test and a small explanation together. Use `*_tests.blood` for helpers that only exist during tests. The standalone build excludes those files.

1. Pick a state owner. For example, put a new national research measure on `Government`, and update it from the annual council in `politics.blood`.
2. Choose the order explicitly. `Society.advance` in `economy.blood` advances weather, industry, harvests, markets, labour, migration and the census before annual city spending, government, diplomacy and city crises. Avoid double-counting a resident or taking resources already reserved by another phase.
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
blood build --release -o build/meanwhile
build/meanwhile --verify-performance
build/meanwhile --study-checkpoints
build/meanwhile --study-cities
build/meanwhile --simulate 100
```

The explicit entry point matters on this toolchain. A bare package check also traverses unused class-builder helpers in the first-party objc package that Blood refuses in external dependencies. Check the app entry point, run the release suite and build the bundle. The native socket test needs access to temporary Unix sockets.

For visual changes regenerate the appropriate `--preview` files and inspect text, window bounds and compact views. For an isolated desktop test, use `/usr/bin/time -l build/meanwhile --soak 60`. It opens a temporary demonstration world and removes it on exit. Use 28800 seconds for a full workday on a dedicated Mac. Record CPU time, peak memory, frame costs, and changes in energy impact while visible, minimised and using Eco. The overnight test should repeatedly exercise pause, resume and time travel.

## Verify real clients

Use disposable agent profiles with `CLAUDE_CONFIG_DIR` and `CODEX_HOME` and a separate absolute `MEANWHILE_HOME`. Launch Meanwhile and the clients from the same configured shell. Review connections using the app. Trust the Codex commands in that test profile. Use only a scratch Git checkout. Verify a chat-only turn, several tools in one turn, a permission request, an interruption, and independent cities for two conversations in the same checkout. Resume one conversation from another directory and verify that it still has the same city. Quit Meanwhile, run one more tool turn, reopen and confirm it appears once. Disconnect the test profiles before moving the binary. Keep private agent data out of issues.

## Release

The `Release Meanwhile for macOS` workflow publishes stable tags in the form `vX.Y.Z`. Protect the release tags and restrict who can create or move them. The default path uses a GitHub-hosted Apple silicon Mac and requires no Apple credentials. It produces an **ad hoc signed** app. macOS may block downloaded copies. Set up Developer ID below before tagging if you want Apple notarisation.

1. Check that `main` has passed verification. Keep the version in `package.blood` and the local bundle defaults in `bundle.blood` current.
2. Tag the intended commit and push the tag to the GitHub remote. For example, for the first release from a clean, up-to-date checkout of `main` run

   ```sh
   git tag -a v0.1.0 -m "Meanwhile 0.1.0"
   git push origin v0.1.0
   ```

3. Review the `release` environment request if protection rules require approval. The workflow stamps the tag version and run number into Info.plist before signing. It unpacks the ZIP, checks the signature and version, runs one simulated year and verifies the SHA-256 digest.
4. Find `Meanwhile-macOS-arm64.zip` and its `.sha256` file on the GitHub Release. Download both into the same directory and run `shasum -a 256 -c Meanwhile-macOS-arm64.zip.sha256`. The separate `Meanwhile-site` Actions artifact contains the static [Astro site](site/README.md) with download links for this tag. Set the repository variable `SITE_BASE` for a subdirectory host. Publishing the website is separate.

Only the final job can write repository contents. It checks that the tag still resolves to the build commit. It will not replace an existing release. If an upload failed partway through, inspect the draft before retrying.

To rehearse packaging locally after the [Mac build](README.md#build-from-source), run `bash .github/scripts/package-mac.sh ad-hoc`. The ZIP and checksum land in `build/release/`. Pull requests and pushes to `main` also receive an ad hoc signed ZIP in the `Meanwhile-macOS-arm64` verification artifact. Native frame timings and previews require Metal. On a hosted runner without a Metal device the workflow reports a warning and still runs compiler checks, the release tests and packaging checks. The signing Mac must support Metal.

### Developer ID and notarisation

- Set the **repository** Actions variable `MEANWHILE_SIGNING` to `developer-id`. A missing setting selects the hosted ad hoc path. An unknown value or a signing failure stops the run.
- Protect the GitHub environment `release` with required reviewers and allow only `main` and trusted version tags. Restrict the self-hosted runner group to this trusted workflow. Review the tagged commit before approving access to the Mac. For signed releases the tag must point at the current tip of `main`.
- Provision an Apple silicon Mac labelled `meanwhile-release` with the pinned Blood toolchain, Homebrew LLVM 21, Xcode, a Developer ID Application identity in the runner's keychain and a notarytool keychain profile. Set `DEVELOPER_ID_APPLICATION` and `NOTARY_PROFILE` in the environment variables to the identity and profile names. Keep private keys and credentials on the signing Mac.
- Run the workflow manually from `main` to rehearse signing, submission to Apple, stapling and validation. This produces a workflow artifact only. Pushing a version tag publishes the verified result.

## Platform investigation

The locked Blood UI package ships native sources for AppKit and Metal, Linux Wayland or X11 with Vulkan, and Windows Win32 with Direct3D. The application currently builds for Apple Silicon macOS. The status button and visibility queries in `menubar.blood` use AppKit through Blood's objc package. A Linux port needs a separate host binding and build target, a native status implementation or a supported fallback, and testing of Unix sockets and file locks. Windows also needs a replacement for Unix socket paths, shell quoting, profile resolution and app packaging. Keep those adapters outside the simulation. First run the same seeded replay comparisons and then the UI and hook suites on each target before claiming support.
