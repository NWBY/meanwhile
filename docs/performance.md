# Performance checks

Measured on an Apple M2 running macOS 26.6.2 with Blood 0.0.26 and a locally signed release build. The tables show one verification run on a shared machine. Repeated measurements below show how timings varied. Offscreen timing includes image upload, layout and presentation. Physical display refresh, input latency, intentional frame pacing and window resizing are outside the measurement.

## Reproduce the run

```sh
app="build/Meanwhile Observatory.app/Contents/MacOS/meanwhile"
"$app" --simulate 100
"$app" --simulate 258
"$app" --simulate 1000
"$app" --benchmark
"$app" --study-projects
```

Each command starts a fresh Orra. The long-run controls use no agents. Projects benchmarks use synthetic turns. The benchmark uses a temporary journal and a 1,180 × 830 native offscreen window. The globe occupies 808 × 640 pixels. The full-window Hide UI mode can cost more.

## Project missions

The 300-year study alternates between Claude Code and Codex every 24 turns. It sends two tool events for each turn and requires the fleet to accept exactly one. All 24 projects reached 150 missions each. Six became works companies, five became research institutes and 13 became relief agencies. All 15 mission types occurred, including 1,055 disaster relief missions, 85 food deliveries and 34 grid repairs.

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Select and apply a mission | 3,600 | 1 µs | 20 µs | 23 µs | 43 µs |
| Advance one month with the projects | 3,600 | 1,004 µs | 1,066 µs | 1,108 µs | 2,237 µs |

Mission timings round up to the next microsecond. They cover selection, the change to the world, the report and the journal append in memory. Hook startup, transport, disk writes and rendering are separate. The encoded journal occupied 202,070 bytes. Replaying the decoded journal took 3.773 seconds. Every original mission report matched by project, date, place, kind and measured outcome. The study also checked investment totals, population and trade.

## Frame times with a century of history

The simulation, journal, cloud textures and Power rankings run on the worker. The window polls for completed editions and continues drawing while the worker runs. The benchmark first reconstructs 1,200 months, then alternates ten frames without commands and ten requesting a month plus an atomic save on **every frame**. In the Projects view, each busy frame also requests a mission, alternating between two projects. Normally a month takes 20 seconds at 1×. Jobs can spill into the following frames. Each mode discards 20 warm-up frames and measures 120 frames per condition.

| Offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| World rotating | 11.59 ms | 11.77 ms | 13.39 ms | 13.50 ms | 16.25 ms |
| Atlas panning at 4.2× | 8.63 ms | 8.97 ms | 9.31 ms | 9.98 ms | 15.60 ms |
| Stationary atlas at 4.2× | 2.74 ms | 2.91 ms | 6.85 ms | 5.87 ms | 9.54 ms |
| Power · Nations | 3.82 ms | 4.07 ms | 4.85 ms | 6.06 ms | 7.25 ms |
| Power · Leaders | 3.92 ms | 4.02 ms | 6.15 ms | 6.26 ms | 7.14 ms |
| Power · Companies | 3.35 ms | 3.92 ms | 4.74 ms | 5.16 ms | 5.45 ms |
| Power · Supply | 3.69 ms | 3.92 ms | 4.61 ms | 5.15 ms | 5.68 ms |
| Projects | 3.54 ms | 3.70 ms | 4.66 ms | 4.82 ms | 5.47 ms |

The Power views focus on the highest-ranked subject at the start of each pass. Supply follows the leading electricity provider by contracted share. A stationary camera spreads background updates over ten frames. The supply overlay shows customer sites and samples at most four paths per frame. Investment decisions, supplier bids, accounts and ranking sorts run outside the window thread.

### How much did the results vary?

| Run | Orbit idle p95 | Orbit stress p95 | Projects stress p95 | Window adoption p95 |
| --- | ---: | ---: | ---: | ---: |
| Before project integration | 11.15 ms | 11.01 ms | — | 25 µs |
| Signed build, first run | 13.39 ms | 13.50 ms | 4.82 ms | 29 µs |
| Signed build, repeat | 19.91 ms | 20.95 ms | 6.23 ms | 27 µs |
| Earlier enterprise development build | 25.33 ms | 31.60 ms | — | 26 µs |
| Signed build immediately afterwards | 16.74 ms | 12.83 ms | 4.27 ms | 22 µs |

The Projects panel stayed within 16.67 ms at p95 in every run. Orbit sometimes exceeded that 60 Hz budget, including during idle frames. The last pair used the same rotating view and a different number of later benchmark modes. Machine conditions varied enough to obscure small differences between builds. The window spent at most 29 µs at p95 adopting a completed simulation update across these runs. This measures a small part of each frame and cannot guarantee smooth presentation on a physical display.

## Worker and adoption

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 1,040 | 1,171 µs | 1,399 µs | 1,628 µs | 1,980 µs |
| Steps that also applied a mission | 130 | 1,172 µs | 1,381 µs | 1,419 µs | 1,645 µs |
| Atomic journal write | 1,040 | 297 µs | 509 µs | 622 µs | 1,633 µs |
| Worker snapshot, rankings, census and weather | 1,040 | 1,114 µs | 5,387 µs | 5,643 µs | 5,857 µs |
| Window snapshot adoption | 1,037 | 12 µs | 29 µs | 32 µs | 48 µs |

Three completed reports arrived after the final timed frame. Adoption includes the snapshot swap, Chronicle append and lead-story selection. An open Chronicle filters new stories incrementally on normal advances. Explicit time travel reconstructs the requested edition on the worker and skips intermediate textures and rankings.

World generation took 2.32 seconds. Reconstructing a century on the worker took 1.16 seconds. The worker totals include warm-up frames. Before Projects, the worker took 1,102 µs at the median and the window took 9 µs to adopt a result.

## Following a hurricane

The benchmark follows Hurricane Alba with the forecast track, Weather panel and lighting visible. It repeats the first month at 18× zoom, centring the eye's path. Each pass discards ten warm-up frames and times 120 frames with the month loaded.

| View | Median | p95 | Maximum |
| --- | ---: | ---: | ---: |
| Forecast tracker | 4.98 ms | 5.73 ms | 6.62 ms |
| Hurricane at 18× | 12.99 ms | 13.77 ms | 15.06 ms |

## Long-run checks

The CLI verifies the population equation every month. At least once per decade it reconciles country populations, cities, trade, employee counts, branches and town payrolls. It checks that each bilateral relationship is unique, trust is bounded and every defence pact has an active trade agreement. It also checks the active supplier and sector of each contract, aggregate contracted volume against demand, sector counts, rolling sales and trailing profit.

| Headless run | Total | Month median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| 100 years | 1.161 s | 961 µs | 1,051 µs | 1,098 µs | 1,616 µs |
| 258 years | 3.764 s | 1,200 µs | 1,339 µs | 1,976 µs | 5,145 µs |
| 1,000 years | 12.314 s | 994 µs | 1,071 µs | 1,206 µs | 25,025 µs |

All runs begin in January 1842. The timer excludes generation. In January 1942 the world had 3,637,043,688 residents and 125 sovereign countries. The millennium produced 1,098,281 Chronicle entries and 4,825,793,044 residents.

| Events | 100 years | 1,000 years |
| --- | ---: | ---: |
| International wars | 87 | 897 |
| Wars in the second half | 42 | 457 |
| Annexations | 61 | 644 |
| Restorations of independence | 58 | 642 |
| New trade pacts | 303 | 2,716 |
| Pacts ended by falling trust | 244 | 2,587 |
| Elections | 2,541 | 24,060 |
| Protests | 1,293 | 9,648 |
| General strikes | 293 | 2,174 |
| Civil wars | 98 | 918 |
| Revolutions | 50 | 253 |
| Coups | 6 | 283 |
| Naval drills | 288 | 3,167 |
| Blockades | 229 | 2,590 |
| Companies founded, including initial firms | 639 | 4,091 |
| Bankruptcies | 388 | 3,846 |
| Nationalisations | 70 | 456 |
| Privatisations | 9 | 314 |
| Overseas openings | 7,316 | 44,564 |
| Overseas closures after losses | 6,026 | 42,160 |
| Changes of industry | 268 | 1,330 |
| Acquisitions of failed companies’ contracts | 11 | 41 |
| Operational shutdowns | 249 | 2,794 |
| Cyberattacks | 0 | 1,358 |
| District power shortages | 113 | 4,994 |
| Other district service shortages | 1,272 | 36,516 |
| Hurricanes | 201 | 2,001 |
| Thunderstorms | 1,200 | 12,000 |
| Blizzards | 477 | 4,783 |
| Wildfires | 311 | 3,009 |
| Eruptions | 36 | 381 |
| Earthquakes | 121 | 1,268 |
| Tsunamis | 17 | 237 |
| Asteroid impacts | 0 | 1 |

These are event counts for one deterministic world. Categories overlap. A shortage is recorded when unmet district demand crosses 25%. One operator failure can therefore produce many district events. The largest grid breach through 2100 was the April 2063 [Serik Solar outage](outage.png). The provider resumed operations in July, when zero districts still met the 25% threshold. The millennium’s largest grid breach hit Serell Fusion in August 2664, with service resuming in September.

The controlled outage test holds the fault constant and varies the customer contracts. A primary provider responsible for 85% of demand goes offline. In the single-provider district, the immediate deficit is 85%. An alternate supplies 28 percentage points in a second district and reserves cover 20 more, leaving 37% unmet. A third district on a separate power supply stays lit. The next month it experiences a data shortfall because its telecom provider operates from the first district.
