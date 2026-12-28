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

On a fresh Orra, the benchmark opens the Weather panel and frames Hurricane Alba. It animates the eye, cloud field, forecast track and planetary lighting through the first month. After ten warm-up frames the 120 remaining frames took **6.79 ms at the median**, 16.64 ms at p95 and 20.30 ms at worst. This measures offscreen rendering with the month already loaded.

## Stress test with a century of history

The worker handles the weather, economy, journal and replay. Once a month it prepares a new snapshot with the weather texture, the population in 60 latitude bands and the new Chronicle entries. The window polls for a result without waiting. Seeking to another date replaces the entire archive.

The benchmark advances the worker by 1,200 months, then alternates ten frames without commands and ten frames requesting a simulated month plus an atomic save on every frame. It discards 20 warm-up frames per camera mode and measures 120 frames per condition. Jobs can spill into the following frames. The benchmark writes to a temporary directory. During regular playback at 1×, one month passes every 20 seconds.

| Native 1,180 × 830 offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| World rotating | 17.70 ms | 19.03 ms | 29.15 ms | 30.15 ms | 38.98 ms |
| Atlas panning at 4.2× | 17.04 ms | 17.43 ms | 27.65 ms | 29.44 ms | 32.21 ms |
| Stationary atlas at 4.2× | 4.10 ms | 4.49 ms | 16.09 ms | 15.00 ms | 17.54 ms |

The previous build measured 20.18 ms while rotating, 18.86 ms panning and 6.01 ms stationary at the median under stress. These are separate runs on the same machine. Observatory devotes 808 × 640 pixels to the map at this window size, down from 896 × 640. The globe has the same diameter. World hides the routine settlement, trade and flight overlays, and Atlas draws fewer labels. The full-window **Hide UI** mode draws a larger globe and is outside these timings.

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 390 | 1,043 µs | 1,296 µs | 1,487 µs | 1,581 µs |
| Atomic journal write | 390 | 299 µs | 428 µs | 515 µs | 3,220 µs |
| Worker snapshot, latitude chart and weather texture | 390 | 1,635 µs | 2,052 µs | 2,121 µs | 2,334 µs |
| Window snapshot adoption | 389 | 8 µs | 18 µs | 22 µs | 26 µs |

Window adoption includes the snapshot swap, Chronicle append and lead-story selection after the channel delivers a result. The last worker job finished after the final timed frame. Frame times also include image upload and offscreen presentation. The benchmark excludes intentional waits between frames, display refresh, resizing, changes of camera tilt and OS input latency. An open Chronicle can also incur time filtering its list.

Rendering dominates the frame time. At high magnification, the renderer can interpolate alternate horizontal pixels when a source texel covers at least two pixels everywhere in the view. Effects and labels still draw at native resolution. In an earlier run before that optimisation the moving atlas took 30.59 ms at the median under stress. The improvement varies with zoom and latitude. A stationary view spreads lighting and cloud refreshes over ten frames. Camera changes repaint the full view.

## What happened over a century?

World generation took 2.72 seconds. The worker caught up on 100 years in 1.12 seconds. The headless century took 1.18 seconds including census checks. In January 1942 Orra had 3,239,007,586 residents, 4,320 cities and 312 abandoned sites. The Chronicle held 137,146 entries, including 29,101 completed reconstruction efforts.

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
