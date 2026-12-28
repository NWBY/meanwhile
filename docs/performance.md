# Performance checks

Measured on an Apple M2 running macOS 26.6.2, using the locally signed release build with Blood 0.0.26. These are single-run measurements on a shared machine. They help track regressions. Actual frame delivery depends on display settings and machine load.

## Reproduce the run

```sh
app=build/Meanwhile.app/Contents/MacOS/meanwhile
"$app" --simulate 100
"$app" --simulate 1000
"$app" --benchmark
```

The CLI simulation starts from the original geography without any player or agent inputs. The world generator runs before the simulation timer starts. The century run checks the population equation every month, then reconciles each country's census and global trade totals every decade.

## Following a hurricane

On a fresh Orra, the benchmark opens the Weather panel and frames Hurricane Alba. It animates the eye, cloud field, forecast track and planetary lighting through the first month. After ten warm-up frames the 120 remaining frames took **6.98 ms at the median**, 16.59 ms at p95 and 17.87 ms at worst. This measures offscreen rendering with the month already loaded.

## Stress test with a century of history

The worker handles the weather, economy, journal and replay. Once a month it prepares a new snapshot with the weather texture and the new Chronicle entries. The window polls for a result without waiting. Seeking to another date replaces the entire archive.

The benchmark advances the worker by 1,200 months, then alternates ten frames without commands and ten frames requesting a simulated month plus an atomic save on every frame. It discards 20 warm-up frames per camera mode and measures 120 frames per condition. Jobs can spill into the following frames. The benchmark writes to a temporary directory. During regular playback at 1×, one month passes every 20 seconds.

| Native 1,180 × 830 offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| Rotating globe | 19.20 ms | 20.18 ms | 28.47 ms | 29.71 ms | 32.07 ms |
| Atlas panning at 4.2× | 17.98 ms | 18.86 ms | 28.95 ms | 28.66 ms | 30.85 ms |
| Stationary atlas at 4.2× | 4.56 ms | 6.01 ms | 14.29 ms | 16.22 ms | 18.71 ms |

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 390 | 1,067 µs | 1,265 µs | 1,387 µs | 1,448 µs |
| Atomic journal write | 390 | 326 µs | 472 µs | 565 µs | 701 µs |
| Worker snapshot and weather texture | 390 | 1,598 µs | 1,790 µs | 1,941 µs | 3,038 µs |
| Window snapshot adoption | 389 | 6 µs | 11 µs | 14 µs | 16 µs |

Window adoption includes the snapshot swap, Chronicle append and lead-story selection after the channel delivers a result. The last worker job finished after the final timed frame. Frame times also include image upload and offscreen presentation. The benchmark excludes intentional waits between frames, display refresh, resizing, changes of camera tilt and OS input latency. An open Chronicle can also incur time filtering its list.

Rendering dominates the frame time. At high magnification, the renderer can interpolate alternate horizontal pixels when a source texel covers at least two pixels everywhere in the view. Effects and labels still draw at native resolution. In an earlier run before that optimisation the moving atlas took 30.59 ms at the median under stress. The improvement varies with zoom and latitude. A stationary view spreads lighting and cloud refreshes over ten frames. Camera changes repaint the full view.

## What happened over a century?

World generation took 2.56 seconds. The worker caught up on 100 years in 1.06 seconds. The headless century took 1.34 seconds including census checks. In January 1942 Orra had 3,239,007,586 residents, 4,320 cities and 312 abandoned sites. The Chronicle held 137,146 entries, including 29,101 completed reconstruction efforts.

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

These counts include active systems at both endpoints, including the opening hurricane. A single event can strike many places. The one asteroid impact in the millennium damaged 142 settlements.

The millennium run took 13.67 seconds. A month took 1.11 ms at the median, 1.62 ms at p99 and 26.13 ms at worst. These are simulation steps in a separate headless run. Loading an old world and seeking through history take longer as the archive grows because the worker reconstructs the requested month from the original journal. The window can keep showing the last completed state during replay.
