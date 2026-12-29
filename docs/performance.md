# Performance checks

Measured on an Apple M2 running macOS 26.6.2 with Blood 0.0.26 and a locally signed release build. The tables show release runs on a shared machine. Repeated measurements below show how timings varied. Offscreen timing includes image upload, layout and presentation. Physical display refresh, input latency, intentional frame pacing and window resizing are outside the measurement.

## Close-up globe

On the M2 above, the release build passed `--verify-performance`. The new coastal drag follows Greyhaven at 18× in Atlas, changes both latitude and longitude every frame and reverses every 30 frames. This includes rebuilding the camera projection. The 18× hurricane test keeps its camera still and advances the storm. Each row covers 120 offscreen frames after warm-up.

| Native view | Median | p95 | Slowest |
| --- | ---: | ---: | ---: |
| Orbit with simulation | 8.71 ms | 9.30 ms | 9.82 ms |
| Atlas pan at 4.2× with simulation | 11.59 ms | 14.05 ms | 24.18 ms |
| Coastal drag at 18× | 12.73 ms | 14.04 ms | 15.23 ms |
| Hurricane at 18× | 14.83 ms | 15.01 ms | 15.25 ms |

The planet retains elevation alongside the atlas colour. A 256 × 256 field uses 256 KiB for local relief, slope and light patterns. Both come from the seed at world creation. A close-up samples four neighbouring atlas cells and uses the field to resolve the shoreline, cloud edges and street lighting. The projection only interpolates alternate columns when even a fine detail sample spans two screen pixels. Blood's task pool splits the visible rows across cores, then the main thread paints weather systems and labels.

In a separate 808 × 644 renderer-only comparison at 18×, a horizontal pan went from 6.10 to 7.19 ms median. A pan that also changed latitude went from 11.15 to 9.11 ms. Stationary refresh went from 0.64 to 0.87 ms. These pairs cover 70 frames each on the same seeded coast and exclude native window work. The extra sampling costs CPU on stationary and longitude-only frames. Parallel projection reduces the cost of changes in tilt.

## Origins experiment

### Discoveries across 100 worlds

[Download the observations](origins-seeds.csv). Run `build/meanwhile-origins --study-worlds 0 100` for the same rows without a header. Each seed uses the desktop terrain, weather, communities, trade and politics without agent input. The study checks population, cities, grain, mineral stocks and shipments every 120 steps and at the end. It runs for 300 years from the first mechanisation, with an 8,000-step cutoff for worlds that never mechanise. All 100 mechanised.

- First mechanisation ranged from 377 CE (seed 99) to 2815 CE (seed 9). Water power led in 45 worlds and steam led in 55.
- One or two regions mechanised at the transition. At year 150, between 1 and 25 of the 128 regions had industrial technology. At year 300 the range was 4 to 40. A region can also lose technology.
- Bloodinium had one source in 54 worlds and two in 46. Miners opened 120 of the 146 deposits. In 11 worlds no one mined it.
- At the end there were 92 to 115 independent, inhabited regions per world. The final census was below the earlier peak in 58 worlds. Each world exhausted between 3 and 36 deposits across all eight minerals.
- Modelled warming at year 300 ranged from 0.4 to 4.3 °C and sea level rise from 17 to 702 mm. The environment and economic measures are fictional indices and scenarios. The study checks behaviour and accounting, with no calibration to Earth.

| Years since mechanisation | Both discoveries | Spaceflight only | Machine learning only | Neither |
| ---: | ---: | ---: | ---: | ---: |
| 150 | 6 | 5 | 28 | 61 |
| 300 | 41 | 9 | 50 | 0 |

These are first discoveries anywhere in the world. Two different regions can make them. Of the 41 worlds with both, 25 discovered machine learning first. For example, seed 10 mechanised in 1201, reached space in 1336 and achieved machine learning in 1337. Seed 11 mechanised in 2121 and achieved machine learning in 2282. Its first spaceflight was still pending when the study ended in 2421.

The ten discovery columns use astronomical years. Zero represents 1 BCE, −1 represents 2 BCE, and a dash means unreached. Region IDs start at zero. Drive 1 means water power and 2 means steam. The counts for industry refer to regional knowledge at each observation. Colonies, unions, independence events, bank runs and exhausted deposits are cumulative. Warming is in tenths of a degree Celsius. The population columns are head counts.

### Replay with a legacy institution

On seed 3751, `build/meanwhile-origins --study-ages` gives one legacy institution a mission every 40 steps. The world began with 837 people in 16 camps. Cultivation appeared in 4500 BCE, bronze casting in 2770 BCE, water mills in 766 CE and mechanisation in January 1566. In January 1866 there were 862,740,489 residents across 6,113 sites, 94 sovereigns and eight regions with machine learning. All 134 missions survived a save and restore. The study checked the census every 12 steps and compared the entire restored simulation against the uninterrupted run, including compressed checkpoints.

In `build/meanwhile-origins --study-worlds 3751 1`, the same planet without agent missions mechanised in 1983. It reached computing in 2128, machine learning in 2158 and spaceflight in 2240. The 417-year difference in mechanisation is specific to these two histories.

### Simulation time during development

The following medians came from successive release builds using the same project schedule. The number of early steps changed from 1,230 to 1,735 as research and diffusion changed. Each run includes 3,600 monthly steps. Some intermediate runs shared the CPU with compilation or other studies, so differences between rows include machine load as well as changes to the simulation.

| Build | Preindustrial step | Industrial month |
| --- | ---: | ---: |
| Previous Origins | 301 µs | 811 µs |
| Population | 310 µs | 824 µs |
| Deposits and trade | 423 µs | 847 µs |
| Branching knowledge | 353 µs | 932 µs |
| Political geography and culture | 346 µs | 918 µs |
| Finance | 847 µs | 912 µs |
| Environment | 348 µs | 934 µs |
| Historical pacing and diffusion | 345 µs | 931 µs |
| Signed build with census fix | 426 µs | 1,127 µs |

In the signed run p95 was 535 µs per early step and 1,245 µs per industrial month. These are worker timings. The window receives a completed snapshot.

### Frame times under load

The signed release ran `--verify-performance` on the same shared Mac. Each view alternates ten idle frames with ten busy frames. Each busy frame requests a full simulation step, well above the usual rate. Each condition has 120 samples after warmup. The second pair begins 65 steps before the first mechanisation and continues into monthly accounting. The third opens the Bloodinium panel 150 years after mechanisation. The jump to that date happens outside the timed loop.

| View | Idle median | Busy median | Idle p95 | Busy p95 | Busy max |
| --- | ---: | ---: | ---: | ---: | ---: |
| Origins globe | 13.70 ms | 14.30 ms | 17.25 ms | 16.32 ms | 18.86 ms |
| Peoples to Power | 14.13 ms | 14.64 ms | 16.53 ms | 16.92 ms | 20.84 ms |
| Regional mines | 14.13 ms | 14.67 ms | 16.52 ms | 17.42 ms | 23.02 ms |
| Industrial globe | 13.65 ms | 14.29 ms | 15.92 ms | 16.15 ms | 19.14 ms |

The Origins window adopted 387 updates during timed loops in 16 µs at the median and 30 µs at p95. Worker activity added 0.51 to 0.60 ms to the Origins median. All performance checks passed. The transition and mining views exceeded 16.67 ms at p95. These timings do not guarantee 60 fps.

An earlier run on this Mac had a much faster baseline of 8.29 ms with the worker running. To check the change under comparable load, I ran the previous and new signed apps consecutively.

| View with worker | Previous median | New median | Previous p95 | New p95 |
| --- | ---: | ---: | ---: | ---: |
| Origins globe | 14.25 ms | 14.28 ms | 16.67 ms | 16.45 ms |
| Peoples to Power | 14.54 ms | 14.47 ms | 16.82 ms | 17.46 ms |

The repeat measured a median of 14.59 ms and p95 of 16.94 ms for the new mines view. The median cost of adopting a snapshot was 14 µs and p95 was 27 µs. The paired measurements suggest that the new simulation has little impact on typical frame times. The slower frames still deserve attention, particularly around mechanisation.

The remaining tables document the earlier industrial baseline.

## Reproduce the run

```sh
app="build/Meanwhile.app/Contents/MacOS/meanwhile"
"$app" --simulate 100
"$app" --simulate 258
"$app" --simulate 1000
"$app" --benchmark
"$app" --study-cities
"$app" --study-checkpoints
"$app" --verify-performance
/usr/bin/time -l "$app" --soak 25
```

The commands use isolated worlds. The checkpoint study uses seed 3751. The timed demo opens a real window. The long-run controls use no agents. City benchmarks use synthetic turns. The benchmark uses a temporary journal and a 1,180 × 830 native offscreen window. The globe occupies 808 × 640 pixels. The full-window Hide UI mode can cost more.

## Real window and archive

The final native run painted 309 frames over 25 seconds and advanced one simulated month. Including app startup, macOS reported 27.41 seconds elapsed, 7.08 seconds of user CPU, 0.15 seconds of system CPU and 157 MiB maximum resident memory. The longest paint took 24.24 ms. Normal mode intentionally waits between frames. The physical window test was short and does not measure battery life, memory growth over a working day or real provider sessions.

On Talen, reconstructing a century took 1,139 ms. The worker saved a checkpoint with 169,684 stories in 21 ms and loaded it in 9 ms. The previous build took 51 ms to write and 86 ms to load the same century. These measurements exclude world generation.

| Saved data | Previous encoding | Compressed bytes | Reduction |
| --- | ---: | ---: | ---: |
| One century of Talen, including simulation state | 2,673,895 bytes of gzipped JSON | 1,216,636 | 54.5% |
| 3,600 city missions, including calendar and seed | 262,531 bytes of JSON | 65,426 | 75.1% |

The checkpoint study encodes the same world both ways. It compares the entire loaded world with a full replay, first at the boundary and again after advancing one month. The size comparison covers one checkpoint and one primary journal. Backups and other centuries take additional space.

## Session cities

The release build ran 3,600 synthetic turns over three centuries, alternating Claude Code and Codex. Each turn sent two tool events. All 24 cities recorded 150 missions apiece. The run produced 11 works companies, seven research institutes and six relief agencies. It exercised all 15 monthly mission types, including 1,088 disaster relief missions, 82 food deliveries and 27 grid repairs.

In this run the cities recorded 38 dictatorships and 18 nuclear standoffs. Seven ended in a stand-down and 11 in a strike. These are outcomes on a single seed with a fixed turn schedule. The deterministic tests also cover an unavailable power grid, a pre-nuclear era, a change of ruler during a crisis, and population reconciliation after a strike.

The table shows a repeat run on the same Mac after other workloads subsided. In an earlier run under heavier load, median frame time in Cities was 8.528 ms idle and 8.656 ms with the worker active. Both runs passed the worker overhead and UI adoption checks. In the repeat run, the 18× coastal drag took 14.41 ms at p95 and the hurricane view took 15.32 ms at p95.

| Operation | Samples | Median | p95 | p99 | Maximum |
| --- | ---: | ---: | ---: | ---: | ---: |
| Select and apply a mission | 3,600 | 1 µs | 20 µs | 23 µs | 105 µs |
| Advance one month with cities | 3,600 | 1,002 µs | 1,084 µs | 1,160 µs | 2,853 µs |
| Cities view, idle | 120 | 4,686 µs | 7,149 µs | 7,830 µs | 7,854 µs |
| Cities view, worker active | 120 | 4,884 µs | 7,177 µs | 8,263 µs | 8,380 µs |
| Adopt a completed edition | 1,038 | 13 µs | 22 µs | 28 µs | 61 µs |

Mission timings include assigning the work, changing the world, recording the result and appending the input in memory. The first save took 1,129 µs including compression of 28 batches. The next save took 237 µs. Reading and validating the journal took 394 µs. Full replay took 4.043 seconds.

The study compares every journal field and every mission report by city, date, place, kind and measured outcome. It checks investment totals, population and trade, loads the third century, then reopens the first. It checks the entire earlier edition including the mission accepted in month 1,200 immediately after the checkpoint.

## Earlier frame times with a century of history

These measurements predate session cities. The simulation, journal, cloud textures and Power rankings run on the worker. The window polls for completed editions and continues drawing while the worker runs. The benchmark first reconstructs 1,200 months, then alternates ten frames without commands and ten requesting a month plus an atomic save on **every frame**. In the Projects view, each busy frame also requests a mission, alternating between two projects. Normally a month takes 20 seconds at 1×. Jobs can spill into the following frames. Each mode discards 20 warm-up frames and measures 120 frames per condition.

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
