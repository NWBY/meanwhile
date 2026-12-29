# Performance checks

Measured on an Apple M2 running macOS 26.6.2 with Blood 0.0.26 and a locally signed release build. These are single runs on a shared machine. Offscreen timing includes image upload, layout and presentation. Physical display refresh, input latency, intentional frame pacing and window resizing are outside the measurement.

## Reproduce the run

```sh
app="build/Meanwhile Observatory.app/Contents/MacOS/meanwhile"
"$app" --simulate 100
"$app" --simulate 1000
"$app" --benchmark
```

The commands start a new Orra without agent inputs. The benchmark uses a temporary journal and a 1,180 × 830 native offscreen window. The globe occupies 808 × 640 pixels. The full-window Hide UI mode can cost more.

## Frame times with a century of history

The simulation, journal, cloud textures and Power rankings run on the worker. The window polls for completed editions and continues drawing while the worker runs. The benchmark first reconstructs 1,200 months, then alternates ten frames without commands and ten requesting a month plus an atomic save on **every frame**. Normally a month takes 20 seconds at 1×. Jobs can spill into the following frames. Each mode discards 20 warm-up frames and measures 120 frames per condition.

| Offscreen frame | Idle median | Stress median | Idle p95 | Stress p95 | Stress max |
| --- | ---: | ---: | ---: | ---: | ---: |
| World rotating | 14.42 ms | 14.98 ms | 20.74 ms | 19.68 ms | 23.00 ms |
| Atlas panning at 4.2× | 11.75 ms | 11.82 ms | 17.69 ms | 18.90 ms | 24.84 ms |
| Stationary atlas at 4.2× | 4.18 ms | 4.60 ms | 15.48 ms | 15.65 ms | 17.23 ms |
| Power · Nations | 5.22 ms | 6.44 ms | 14.19 ms | 14.78 ms | 17.98 ms |
| Power · Leaders | 5.59 ms | 6.52 ms | 14.60 ms | 15.12 ms | 18.76 ms |
| Power · Companies | 4.68 ms | 4.90 ms | 14.79 ms | 14.76 ms | 17.62 ms |

Each Power pass focuses on the top-ranked subject at the start of the pass. The camera stays still while the world, subject data and overlays animate. The three Power views stayed within 16.67 ms at p95 under stress. Some individual frames and the rotating and panning p95 exceeded that budget. A stationary camera spreads background updates over ten frames. Changing the camera requires a full repaint.

The original weather build's rotating median under stress varied from 10.19 ms at the start of development to 14.31 ms on a control run shortly before signing the new build. The latter run measured 19.22 ms at p95. Scene changes and background load make small differences between builds hard to attribute. The new and original simulations also reach different states by the time the stress test starts.

## Worker and adoption

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Worker simulation step | 780 | 1,129 µs | 1,515 µs | 1,881 µs | 3,447 µs |
| Atomic journal write | 780 | 295 µs | 467 µs | 577 µs | 7,475 µs |
| Worker snapshot, rankings, census and weather | 780 | 1,097 µs | 5,762 µs | 6,571 µs | 9,670 µs |
| Window snapshot adoption | 779 | 12 µs | 25 µs | 31 µs | 56 µs |

The final report arrived after the last timed frame. Window adoption includes the snapshot swap, Chronicle append and lead-story selection. Opening a long Chronicle or seeking to a different date incurs additional work. An open Chronicle filters new stories incrementally on normal advances. Replay skips the intermediate cloud textures and rankings.

World generation took 2.57 seconds. The worker caught up on 100 years in 1.20 seconds. Before Power, the control run's median simulation step was 993 µs and a century of catch-up took 1.05 seconds. Computing the harvest policy for each settlement individually initially cost 1.53 ms per simulated month in a headless run. Applying it once per country brought the median close to one millisecond with firms enabled.

## Following a hurricane

The benchmark follows Hurricane Alba with the forecast track, Weather panel and lighting visible. It repeats the first month at 18× zoom, centring the eye's path. Each pass discards ten warm-up frames and times 120 frames with the month loaded.

| View | Median | p95 | Maximum |
| --- | ---: | ---: | ---: |
| Forecast tracker | 6.72 ms | 16.21 ms | 18.61 ms |
| Hurricane at 18× | 14.67 ms | 23.25 ms | 27.92 ms |

## Long-run checks

The CLI verifies the population equation every month. At least once per decade it reconciles country populations, cities, trade, employee counts, branches and town payrolls. It also checks that each bilateral relationship is unique, trust is bounded and every defence pact has an active trade agreement.

| Headless run | Total | Month median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| 100 years | 1.309 s | 1,087 µs | 1,250 µs | 1,288 µs | 1,744 µs |
| 1,000 years | 14.053 s | 1,148 µs | 1,265 µs | 1,569 µs | 17,300 µs |

Both runs begin in January 1842 and exclude world generation from the timer. In January 1942 the world had 3,793,182,762 residents and 124 sovereign countries. The millennium produced 1,001,008 Chronicle entries and 4,880,253,722 residents. Longer seeks reconstruct earlier events from the journal while the window displays the last completed edition.

| Events | 100 years | 1,000 years |
| --- | ---: | ---: |
| International wars | 90 | 855 |
| Wars in the second half of the run | 50 | 393 |
| Annexations | 65 | 602 |
| Restorations of independence | 61 | 600 |
| New trade pacts | 299 | 2,507 |
| Pacts ended by falling trust | 247 | 2,379 |
| Elections | 2,448 | 24,145 |
| Protests | 1,443 | 8,322 |
| General strikes | 325 | 1,816 |
| Civil wars | 92 | 776 |
| Revolutions | 35 | 233 |
| Coups | 12 | 243 |
| Naval drills | 323 | 3,130 |
| Blockades | 225 | 2,408 |
| Companies founded, including initial firms | 608 | 1,179 |
| Bankruptcies | 354 | 923 |
| Nationalisations | 128 | 349 |
| Overseas openings | 6,272 | 57,949 |
| Overseas closures after losses | 5,138 | 55,822 |
| Hurricanes | 201 | 2,001 |
| Thunderstorms | 1,200 | 12,000 |
| Blizzards | 477 | 4,783 |
| Wildfires | 311 | 3,009 |
| Eruptions | 36 | 381 |
| Earthquakes | 121 | 1,268 |
| Tsunamis | 17 | 235 |
| Asteroid impacts | 0 | 1 |

These are event counts for a single deterministic world. A demonstration can become a strike or a civil war. The categories overlap. Across 160 bilateral links, trust ranged from −100 to 100 at both endpoints. In the earlier model, rising trust permanently protected 126 of 128 countries by year 100. The new rules allow former allies to go to war, and tests cover a betrayal at maximum trust.

The first company model opened 2,068 overseas branches in a millennium and ran out of suitable sites. After adding withdrawals for sustained local losses, firms opened 28,588 overseas branches in years 501–1,000.
