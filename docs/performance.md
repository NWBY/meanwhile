# Performance checks

Measured on an Apple M2 running macOS 26.6.2 with Blood 0.0.26 and a locally signed release build. The tables show one verification run on a shared machine. Repeated measurements below show how timings varied. Offscreen timing includes image upload, layout and presentation. Physical display refresh, input latency, intentional frame pacing and window resizing are outside the measurement.

## Origins experiment

The experimental build adds two paired frame tests to `--verify-performance`. Each view alternates groups of ten idle and ten busy frames. The worker receives one full simulation step per busy frame, far more than during ordinary play. Each row uses 120 samples per condition after warmup. The second pair opens Peoples before 1842 and continues into Power after the switch to monthly accounts.

| View | Idle median | Busy median | Busy p95 | Busy maximum |
| --- | ---: | ---: | ---: | ---: |
| Origins globe | 10.99 ms | 11.54 ms | 13.73 ms | 19.55 ms |
| Peoples to Power | 11.45 ms | 11.76 ms | 13.45 ms | 15.46 ms |

The UI adopted Origins updates in 8 µs at the median and 17 µs at p95 over 258 publications. The globe occasionally exceeded 16.67 ms. These numbers describe one local offscreen run and do not guarantee a physical frame rate. The separate hurricane close-up at 18× zoom took 18.41 ms at p95.

Run `build/meanwhile-origins --study-ages` to reproduce the simulation check. On seed 3751 the first 1,200 steps took 383 µs each at the median and 481 µs at p95. The next 3,096 months took 1.03 ms at the median and 1.09 ms at p95. The study checked the census every 12 steps and verified the compressed 1842 checkpoint, journal and restored 2100 simulation state. One project kept all 108 missions. The world went from 837 people at 16 sites to 3,902,785,524 people at 9,676 sites, with 33 space firms and 15 AI firms in 2100.

The remaining tables document the earlier industrial baseline.

## Reproduce the run

```sh
app="build/Meanwhile.app/Contents/MacOS/meanwhile"
"$app" --simulate 100
"$app" --simulate 258
"$app" --simulate 1000
"$app" --benchmark
"$app" --study-projects
"$app" --study-checkpoints
"$app" --verify-performance
/usr/bin/time -l "$app" --soak 25
```

The commands use isolated worlds. The checkpoint study uses seed 3751. The timed demo opens a real window. The long-run controls use no agents. Projects benchmarks use synthetic turns. The benchmark uses a temporary journal and a 1,180 × 830 native offscreen window. The globe occupies 808 × 640 pixels. The full-window Hide UI mode can cost more.

## Real window and archive

The final native run painted 309 frames over 25 seconds and advanced one simulated month. Including app startup, macOS reported 27.41 seconds elapsed, 7.08 seconds of user CPU, 0.15 seconds of system CPU and 157 MiB maximum resident memory. The longest paint took 24.24 ms. Normal mode intentionally waits between frames. The physical window test was short and does not measure battery life, memory growth over a working day or real provider sessions.

On Talen, reconstructing a century took 1,139 ms. The worker saved a checkpoint with 169,684 stories in 21 ms and loaded it in 9 ms. The previous build took 51 ms to write and 86 ms to load the same century. These measurements exclude world generation.

| Saved data | Previous encoding | Compressed bytes | Reduction |
| --- | ---: | ---: | ---: |
| One century of Talen, including simulation state | 2,673,895 bytes of gzipped JSON | 1,216,636 | 54.5% |
| 3,600 project missions, including calendar and seed | 202,105 bytes of JSON | 58,242 | 71.2% |

The checkpoint study encodes the same world both ways. It compares the entire loaded world with a full replay, first at the boundary and again after advancing one month. The size comparison covers one checkpoint and one primary journal. Backups and other centuries take additional space.

## Project missions

The 300-year study alternates between Claude Code and Codex every 24 turns. It sends two tool events for each turn and requires the fleet to accept exactly one. All 24 projects reached 150 missions each. Six became works companies, five became research institutes and 13 became relief agencies. All 15 mission types occurred, including 1,056 disaster relief missions, 85 food deliveries and 40 grid repairs.

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Select and apply a mission | 3,600 | 1 µs | 19 µs | 21 µs | 31 µs |
| Advance one month with the projects | 3,600 | 990 µs | 1,035 µs | 1,066 µs | 2,999 µs |

Mission timings round up to the next microsecond. They cover selection, the change to the world, the report and the journal append in memory. Hook startup, transport, disk writes and rendering are separate. The first atomic save took 916 µs, including compression of 28 complete batches. Reusing those batches with 16 remaining missions took 198 µs. Reading and validating the journal took 368 µs and full replay took 3.592 seconds.

The study compares every journal field and every mission report by project, date, place, kind and measured outcome. It checks investment totals, population and trade, loads the third century, then reopens the first. It checks the entire earlier edition including the mission accepted in month 1,200 immediately after the checkpoint.

## Frame times with a century of history

The simulation, journal, cloud textures and Power rankings run on the worker. The window polls for completed editions and continues drawing while the worker runs. The benchmark first reconstructs 1,200 months, then alternates ten frames without commands and ten requesting a month plus an atomic save on **every frame**. In the Projects view, each busy frame also requests a mission, alternating between two projects. Normally a month takes 20 seconds at 1×. Jobs can spill into the following frames. Each mode discards 20 warm-up frames and measures 120 frames per condition.

| Offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| World rotating | 7.541 ms | 8.353 ms | 8.294 ms | 8.819 ms | 9.224 ms |
| Atlas panning at 4.2× | 11.555 ms | 11.702 ms | 12.221 ms | 12.476 ms | 18.821 ms |
| Stationary atlas at 4.2× | 2.931 ms | 3.041 ms | 7.165 ms | 6.047 ms | 9.031 ms |
| Power · Nations | 4.193 ms | 3.883 ms | 5.558 ms | 5.455 ms | 7.141 ms |
| Power · Leaders | 4.075 ms | 3.673 ms | 7.040 ms | 5.936 ms | 7.745 ms |
| Power · Companies | 3.411 ms | 3.096 ms | 4.147 ms | 4.362 ms | 5.013 ms |
| Power · Supply | 3.538 ms | 3.296 ms | 4.196 ms | 4.726 ms | 5.012 ms |
| Projects | 3.644 ms | 3.004 ms | 4.415 ms | 4.194 ms | 5.035 ms |

During automatic rotation below 0.34 pixels per frame, successive frames alternate halves of the globe. The full resolution texture stays in memory. A camera jump, pan, change of layer or the end of rotation refreshes the entire globe. Tests compare the settled image with a fresh render. Stationary views spread background updates across ten frames. The weather tracker measured 6.00 ms at p95 and the 18× hurricane view measured 14.27 ms.

### Variance on the shared Mac

| Run | Orbit idle p95 | Orbit busy p95 | Projects busy p95 | Adoption p95 |
| --- | ---: | ---: | ---: | ---: |
| Before this series | 10.25 ms | 10.89 ms | 4.05 ms | 26 µs |
| Archive build under heavy load | 67.92 ms | 67.57 ms | 24.06 ms | 36 µs |
| Full feature build before rotation change | 38.15 ms | 35.13 ms | 9.52 ms | 32 µs |
| Repeated control, original build | 48.44 ms | 46.10 ms | 14.07 ms | 35 µs |
| Repeated full build before rotation change | 18.57 ms | 20.14 ms | 4.56 ms | 30 µs |
| Before archive compression changes | 6.65 ms | 7.10 ms | 4.00 ms | 25 µs |
| With lossless checkpoints and journal batches | 8.29 ms | 8.82 ms | 4.19 ms | 26 µs |

The final offscreen p95s were inside a 16.67 ms frame budget. The slowest atlas pan reached 18.82 ms. Several earlier runs exceeded it, including frames with no worker command. Differences in system load make a precise attribution to any single change unreliable.

## Worker and adoption

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Compute | 1,040 | 1,090 µs | 1,139 µs | 1,158 µs | 1,899 µs |
| Compute with mission | 130 | 1,080 µs | 1,137 µs | 1,155 µs | 1,155 µs |
| Atomic save | 1,040 | 228 µs | 307 µs | 381 µs | 586 µs |
| Snapshot + weather texture | 1,040 | 948 µs | 5,262 µs | 5,447 µs | 5,595 µs |
| UI adoption | 1,037 | 11 µs | 26 µs | 33 µs | 40 µs |

Three worker reports arrived after the last measured frame. The mission row is a subset of Compute. These times include warm-up commands. Generation took 2.28 s and the initial 100-year worker job took 1.13 s. Checkpoint timing is measured separately.

The CI command `--verify-performance` requires the busy median for each view to stay within 1.5 times the idle median plus 1 ms. The worker median must stay at or below 8 ms and window adoption at or below 500 µs at p95. The normal benchmark reports timings without applying these budgets.

## Long-run checks

The CLI verifies the population equation every month. At least once per decade it reconciles country populations, cities, trade, employee counts, branches and town payrolls. It checks that each bilateral relationship is unique, trust is bounded and every defence pact has an active trade agreement. It also checks the active supplier and sector of each contract, aggregate contracted volume against demand, sector counts, rolling sales and trailing profit.

| Headless run | Total | Month median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| 100 years | 1.800 s | 1,466 µs | 1,733 µs | 2,294 µs | 3,885 µs |
| 258 years | 4.214 s | 1,375 µs | 1,536 µs | 1,604 µs | 3,564 µs |
| 1,000 years | 15.930 s | 1,330 µs | 1,426 µs | 1,475 µs | 4,437 µs |

The headless controls used the same simulation before the final rendering change. All begin in January 1842, with generation excluded from the timer. January 1942 had 3,637,403,575 residents and 126 sovereign countries. The millennium ended with 4,771,885,293 people and 1,091,378 newspaper entries. These controls retain the complete history in memory to count events.

| Events | 100 years | 1,000 years |
| --- | ---: | ---: |
| International wars | 93 | 982 |
| Wars in the second half | 43 | 493 |
| Annexations | 70 | 681 |
| Restorations of independence | 68 | 678 |
| New trade pacts | 299 | 2,793 |
| Pacts ended by falling trust | 245 | 2,646 |
| Elections | 2,504 | 24,088 |
| Protests | 1,282 | 10,149 |
| General strikes | 273 | 2,424 |
| Civil wars | 101 | 1,044 |
| Revolutions | 36 | 278 |
| Coups | 9 | 321 |
| Naval drills | 302 | 3,247 |
| Blockades | 227 | 2,668 |
| Companies founded, including initial firms | 633 | 4,615 |
| Bankruptcies | 379 | 4,371 |
| Nationalisations | 59 | 457 |
| Privatisations | 7 | 323 |
| Overseas openings | 7,291 | 47,064 |
| Overseas closures after losses | 5,972 | 44,575 |
| Changes of industry | 269 | 1,307 |
| Acquisitions of failed companies’ contracts | 12 | 45 |
| Operational shutdowns | 248 | 2,781 |
| Cyberattacks | 0 | 1,352 |
| District power shortages | 109 | 1,317 |
| Other district service shortages | 1,233 | 33,304 |
| Hurricanes | 201 | 2,001 |
| Thunderstorms | 1,200 | 12,000 |
| Blizzards | 477 | 4,783 |
| Wildfires | 311 | 3,009 |
| Eruptions | 36 | 381 |
| Earthquakes | 121 | 1,268 |
| Tsunamis | 17 | 237 |
| Asteroid impacts | 0 | 1 |

These are event counts for one deterministic world. Categories overlap. A shortage is recorded when unmet district demand crosses 25%. One operator failure can therefore produce many district events. The largest grid breach in this run was the September 2009 [Verov Solar outage](outage.png). The provider resumed operations in November, when zero districts still met the 25% threshold.

The controlled outage test holds the fault constant and varies the customer contracts. A primary provider responsible for 85% of demand goes offline. In the single-provider district, the immediate deficit is 85%. An alternate supplies 28 percentage points in a second district and reserves cover 20 more, leaving 37% unmet. A third district on a separate power supply stays lit. The next month it experiences a data shortfall because its telecom provider operates from the first district.
