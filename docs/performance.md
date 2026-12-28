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

## How much time does the window spend on a new census?

The simulation worker owns the calendar, research journal, trade and population model. It sends a completed snapshot to the window. The window checks for available results without waiting. A separate snapshot is used for past dates so exploration cannot overwrite live history.

The frame benchmark first generates Orra and advances the worker by 1,200 months. It alternates ten frames without commands and ten frames requesting a full month plus an atomic save on every frame. The first 20 frames in each camera mode warm the renderer. It then measures 120 frames per condition. The worker uses a temporary directory. At normal speed, one month passes every 20 seconds.

| Native 1,180 × 830 offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| Rotating globe | 12.50 ms | 13.22 ms | 17.66 ms | 18.70 ms | 24.45 ms |
| Atlas panning at 4.2× | 17.68 ms | 18.06 ms | 28.11 ms | 28.87 ms | 38.12 ms |
| Stationary atlas at 4.2× | 4.26 ms | 4.64 ms | 14.29 ms | 14.90 ms | 16.56 ms |

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 390 | 608 µs | 765 µs | 867 µs | 1,351 µs |
| Atomic journal write | 390 | 330 µs | 491 µs | 596 µs | 729 µs |
| Window snapshot adoption | 389 | 4 µs | 9 µs | 61 µs | 74 µs |

Snapshot adoption times the swap and lead-story selection after the channel yields a result. One worker result arrived after the last timed frame. Its computation and save are included in the worker rows. The frame numbers include the native offscreen draw, image upload and any completed update handled during the frame. A worker job can finish during a subsequent frame. The test excludes the desktop's intentional pacing waits, display refresh, interactive window resizing and ordinary OS input latency.

The first renderer baseline measured 19.0 ms median in orbit and 36.2 ms while panning. The renderer now skips unnecessary night shading in daylight and refreshes a stationary map one strip at a time. Camera changes refresh the complete view. The initial baseline and later runs took place under different loads. One earlier stress run recorded a 470 ms maximum on the moving atlas. The source of that outlier was not isolated. The packaged run above did not reproduce it. Repeat the comparison before attributing any individual frame spike to simulation.

## What happened over a century?

The packaged run took 2.71 seconds for initial generation and 622 ms for the worker's 100-year catch-up. The separate headless century took 605 ms, including the census checks. It reached January 1942 with 3,792,663,414 residents, 4,781 cities and 122 abandoned sites. There were seven annexations and seven returns to independence, with 57,924 recorded events in total.

A separate 1,000-year release run took 7.36 seconds, with a median step of 614 µs. The population reached 4,692,920,665. Events are replayed from the start of the journal, so starting an old world and seeking far into its history take longer. These operations run on the worker. The UI continues to show the most recent completed state in the meantime.
