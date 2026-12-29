# Performance checks

Measured on an Apple M2 running macOS 26.6.2 with Blood 0.0.26 and a locally signed release build. The tables show the final verification run on a shared machine. Additional runs below illustrate variability. Offscreen timing includes image upload, layout and presentation. Physical display refresh, input latency, intentional frame pacing and window resizing are outside the measurement.

## Reproduce the run

```sh
app="build/Meanwhile Observatory.app/Contents/MacOS/meanwhile"
"$app" --simulate 100
"$app" --simulate 258
"$app" --simulate 1000
"$app" --benchmark
```

The commands start a new Orra without agent inputs. The benchmark uses a temporary journal and a 1,180 × 830 native offscreen window. The globe occupies 808 × 640 pixels. The full-window Hide UI mode can cost more.

## Frame times with a century of history

The simulation, journal, cloud textures and Power rankings run on the worker. The window polls for completed editions and continues drawing while the worker runs. The benchmark first reconstructs 1,200 months, then alternates ten frames without commands and ten requesting a month plus an atomic save on **every frame**. Normally a month takes 20 seconds at 1×. Jobs can spill into the following frames. Each mode discards 20 warm-up frames and measures 120 frames per condition.

| Offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| World rotating | 9.52 ms | 10.42 ms | 10.38 ms | 11.05 ms | 12.36 ms |
| Atlas panning at 4.2× | 8.46 ms | 8.67 ms | 8.89 ms | 9.40 ms | 15.15 ms |
| Stationary atlas at 4.2× | 2.61 ms | 2.67 ms | 6.79 ms | 5.47 ms | 8.49 ms |
| Power · Nations | 3.43 ms | 3.32 ms | 4.75 ms | 5.21 ms | 6.73 ms |
| Power · Leaders | 3.51 ms | 3.11 ms | 6.11 ms | 5.20 ms | 6.56 ms |
| Power · Companies | 3.04 ms | 3.41 ms | 4.01 ms | 4.15 ms | 4.48 ms |
| Power · Supply | 3.23 ms | 3.36 ms | 3.75 ms | 4.08 ms | 4.40 ms |

The Power views focus on the highest-ranked subject at the start of each pass. Supply follows the leading electricity provider by contracted share. A stationary camera spreads background updates over ten frames. The supply overlay shows customer sites and samples at most four paths per frame. Investment decisions, supplier bids, accounts and ranking sorts run outside the window thread.

In an earlier measurement during development, Companies and Supply reached 4.44 ms and 4.83 ms at p95 under stress. Rotating orbit reached 23.55 ms and Nations reached 19.11 ms, exceeding the 16.67 ms frame budget for 60 Hz. A baseline of the previous release measured 22.77 ms for orbit and 15.68 ms for Companies. Scene changes and background load make the difference between runs difficult to attribute. These timings cannot guarantee a steady frame rate.

## Worker and adoption

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 910 | 1,098 µs | 1,165 µs | 1,187 µs | 2,699 µs |
| Atomic journal write | 910 | 232 µs | 328 µs | 416 µs | 7,342 µs |
| Worker snapshot, rankings, census and weather | 910 | 955 µs | 5,290 µs | 5,520 µs | 5,700 µs |
| Window snapshot adoption | 907 | 10 µs | 26 µs | 30 µs | 34 µs |

Three completed reports arrived after the final timed frame. Adoption includes the snapshot swap, Chronicle append and lead-story selection. An open Chronicle filters new stories incrementally on normal advances. Explicit time travel reconstructs the requested edition on the worker and skips intermediate textures and rankings.

World generation took 2.23 seconds. Reconstructing a century on the worker took 1.14 seconds. The prior release measured 1.18 ms per worker step at the median, and 11 µs to adopt the result. The additional Supply benchmark brings the sample count from 780 to 910.

## Following a hurricane

The benchmark follows Hurricane Alba with the forecast track, Weather panel and lighting visible. It repeats the first month at 18× zoom, centring the eye's path. Each pass discards ten warm-up frames and times 120 frames with the month loaded.

| View | Median | p95 | Maximum |
| --- | ---: | ---: | ---: |
| Forecast tracker | 4.96 ms | 5.31 ms | 5.38 ms |
| Hurricane at 18× | 13.15 ms | 13.64 ms | 13.88 ms |

## Long-run checks

The CLI verifies the population equation every month. At least once per decade it reconciles country populations, cities, trade, employee counts, branches and town payrolls. It checks that each bilateral relationship is unique, trust is bounded and every defence pact has an active trade agreement. It also checks the active supplier and sector of each contract, aggregate contracted volume against demand, sector counts, rolling sales and trailing profit.

| Headless run | Total | Month median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| 100 years | 1.142 s | 948 µs | 1,025 µs | 1,049 µs | 1,313 µs |
| 258 years | 3.066 s | 1,000 µs | 1,041 µs | 1,065 µs | 1,689 µs |
| 1,000 years | 12.102 s | 987 µs | 1,050 µs | 1,483 µs | 8,043 µs |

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
