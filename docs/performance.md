# Performance checks

Measured on an Apple M2 running macOS 26.6.2, using the locally signed release build with Blood 0.0.26. These are single-run measurements on a shared machine. They help track regressions. Actual frame delivery depends on display settings and machine load.

## Reproduce the run

```sh
app="build/Meanwhile Observatory.app/Contents/MacOS/meanwhile"
"$app" --simulate 100
"$app" --simulate 1000
"$app" --benchmark
```

The CLI simulation starts from the original geography without any player or agent inputs. The world generator runs before the simulation timer starts. The century run checks the population equation every month, then reconciles each country's census and global trade totals every decade.

## Following a hurricane

On a fresh Orra, the benchmark follows Hurricane Alba for its first month with the forecast track, Weather panel and planetary lighting visible. It repeats that month at maximum zoom with the eye's path centred. Each pass discards ten warm-up frames and times the following 120 offscreen frames with the month already loaded.

| View | Median | p95 | Maximum |
| --- | ---: | ---: | ---: |
| Forecast tracker | 4.89 ms | 5.12 ms | 5.28 ms |
| Hurricane at 18× | 12.20 ms | 12.82 ms | 13.61 ms |

The previous Observatory build measured 4.86 ms at the median and 5.13 ms at p95 in the tracker on the same machine. The first close-up test with the new clouds took 23.29 ms at the median. The renderer now shares a cloud sample across a 2 × 2 block when the source is magnified and away from the limb. Rain, snow, lightning and the forecast still draw at full resolution. The cloud size and storm mix also affect these results.

## Stress test with a century of history

The worker handles the weather, economy, journal and replay. Once a month it prepares a new snapshot with the weather texture, the population in 60 latitude bands and the new Chronicle entries. The window polls for a result without waiting. Seeking to another date replaces the entire archive.

The benchmark advances the worker by 1,200 months, then alternates ten frames without commands and ten frames requesting a simulated month plus an atomic save on every frame. It discards 20 warm-up frames per camera mode and measures 120 frames per condition. Jobs can spill into the following frames. The benchmark writes to a temporary directory. During regular playback at 1×, one month passes every 20 seconds.

| Native 1,180 × 830 offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| World rotating | 9.38 ms | 10.29 ms | 10.45 ms | 10.82 ms | 11.30 ms |
| Atlas panning at 4.2× | 8.38 ms | 8.69 ms | 8.81 ms | 9.37 ms | 15.06 ms |
| Stationary atlas at 4.2× | 2.59 ms | 2.68 ms | 6.58 ms | 5.43 ms | 8.32 ms |

In a separate run before the weather changes, the same three medians under stress were 13.64 ms, 12.07 ms and 2.98 ms. The scene and worker can fall into different phases between runs, particularly during the stationary test. The map occupies 808 × 640 pixels in this window. The full-window **Hide UI** mode draws a larger globe and is outside these timings.

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 390 | 840 µs | 882 µs | 901 µs | 1,554 µs |
| Atomic journal write | 390 | 258 µs | 327 µs | 368 µs | 574 µs |
| Worker snapshot, latitude chart and weather texture | 390 | 886 µs | 5,220 µs | 5,511 µs | 5,760 µs |
| Window snapshot adoption | 387 | 8 µs | 23 µs | 25 µs | 29 µs |

The worker keeps a reusable field of turbulence and caches textures for active systems. Creating a hurricane involves more work than advancing one already in motion. Snapshot preparation previously took 1,398 µs at the median and 1,521 µs at p95. The new method reduces the median and raises the p95. Replay skips texture creation for intermediate months.

Window adoption includes the snapshot swap, Chronicle append and lead-story selection after the channel delivers a result. Three remaining reports were collected after the timed frames. Frame times also include image upload and offscreen presentation. The benchmark excludes intentional waits between frames, display refresh, resizing, changes of camera tilt and OS input latency. An open Chronicle can also incur time filtering its list.

Rendering dominates the frame time. At high magnification, the renderer can interpolate alternate horizontal pixels when a source texel covers at least two pixels everywhere in the view. Markers and labels still draw at native resolution. In an earlier run before that optimisation the moving atlas took 30.59 ms at the median under stress. The improvement varies with zoom and latitude. A stationary view spreads lighting and cloud refreshes over ten frames. Camera changes repaint the full view.

## What happened over a century?

World generation took 2.28 seconds. The worker caught up on 100 years in 0.89 seconds. The headless century took 0.89 seconds including census checks. Comparing the two century reports before and after the weather changes gave identical results after excluding timings. In January 1942 Orra had 3,239,007,586 residents, 4,320 cities and 312 abandoned sites. The Chronicle held 137,146 entries, including 29,101 completed reconstruction efforts.

| Events formed | 100 years | 1,000 years |
| --- | ---: | ---: |
| Hurricanes | 201 | 2,001 |
| Thunderstorms | 1,200 | 12,000 |
| Blizzards | 477 | 4,783 |
| Wildfires | 311 | 3,009 |
| Eruptions | 36 | 381 |
| Earthquakes | 121 | 1,268 |
| Tsunamis | 17 | 238 |
| Asteroid impacts | 0 | 1 |

The 1,000-year column comes from the original weather build. The Observatory century reproduced its population, weather events, story count and completed repairs. These counts include active systems at both endpoints, including the opening hurricane. A single event can strike many places. The one asteroid impact in the millennium damaged 142 settlements.

For reference, the millennium run on the original weather build took 13.67 seconds. A month took 1.11 ms at the median, 1.62 ms at p99 and 26.13 ms at worst. These are simulation steps in a separate headless run. Loading an old world and seeking through history take longer as the archive grows because the worker reconstructs the requested month from the original journal. The window can keep showing the last completed state during replay.
