# Meanwhile

A fictional planet to watch on your second monitor while Claude Code and Codex work. **Orra** starts in January 1842 with 128 countries, 1,152 cities including capitals and 11,136 towns. Every month its residents grow food, change jobs, build infrastructure and move between settlements. Each of [your projects](#follow-your-projects) can put down roots there and keep working between agent runs.

![World view with Orra, a census by latitude and the lead story about Hurricane Alba.](docs/planet.png)

## Try the Observatory interface

This branch builds a separate Mac app at `build/Meanwhile Observatory.app`. Close the original Meanwhile before opening it. Both builds use the same lock and agent socket. Observatory imports an older world once and then saves to its own v5 journal. The planet takes a few seconds to generate at launch.

**World** shows the planet, its current census and one story. Hover over the latitude chart to see how many people live in each three-degree band. Click a bar to visit its largest settlement. Click the country, city or town count to browse those places. The monthly change shows global growth or decline. Select the lead story to track an active storm or visit the place in the news.

**Hide UI** or **H** expands the globe across the window. The return button fades after four seconds. Move the pointer to the upper left, press **H** again or use **Escape** to restore the controls. [See the globe on its own.](docs/quiet.png)

## Explore the world

- Drag or use the arrow keys to turn the globe. Scroll or use **+** and **−** to zoom. **Orbit** returns to the rotating world view.
- Switch to **Atlas** to see place names and flights. Click a marker to inspect a place, or click a label to move closer. Capitals appear first, followed by other cities at 1.65× and towns at 3.4×. Click land between markers to select a nearby settlement in that country.
- Toggle **Borders** for a political map. Uppercase map labels name countries at their capitals. In **Atlas**, choose **Countries** to browse the directory, then **All places** to see every settlement in the selected country.
- Search by the beginning of a country, city or town name. Try `Faran`, `Fenelton` or `Greyhaven`. **Explore** jumps to a place in another country.
- **Next flight** centres the camera on one of 512 scheduled flights. **Destination** takes you to the arrival city.
- **F** toggles full screen. Pause with **Space** or the button beside the date. This freezes the planet, clouds, flights and ambient animation. Agent events still arrive.

![The political map around the port of Greyhaven in Faran.](docs/atlas.png)

## Follow a storm

Choose **Weather** at the top of the window. Click a storm in the list or click its eye. The view frames the storm and its destination. The orange dashes show the forecast track. Click land to inspect a nearby settlement's temperature, wind, precipitation and cloud cover.

On a fresh Orra, **Hurricane Alba** forms in January 1842 over 34°C water. It reaches **Koresport** in May, about 80 seconds after the world starts at 1× speed. Leave the panel open at landfall to see how much housing the town must restore. **Local history** shows the warning, damage and eventual completion of repairs. You can revisit the same months in the Chronicle.

![Hurricane Alba approaching Koresport in February 1842, with a forecast track and other active systems.](docs/weather.png)

Compare [six hurricanes at the same scale](docs/hurricanes.png). Galen is compact, Soren has long, sweeping rainbands and Kato has a wide eye. A storm's birthplace, destination and start month give it a repeatable shape. Its core turns faster than its outer bands, the spiral reverses across the equator, and the clouds stretch and break up after landfall. Wind speed influences size alongside those individual traits. Two storms with similar winds can cover different areas.

[Thunderstorms, blizzards, wildfires and eruptions](docs/fronts.png) have their own cloud shapes and motion. Look for lightning along the storm front, windblown snow and ash drifting away from a vent. The width of the visible clouds is separate from the distance used to calculate damage.

The atmosphere updates once per simulated month on a 128 × 64 grid. The renderer moves storms and clouds between updates. This is a stylised climate model. A hurricane takes four simulated months to cross the ocean so there is time to follow it. The global temperature anomaly reflects long-term warming, technological development, climate cycles and temporary cooling after eruptions or impacts.

- Warm, humid oceans can produce hurricanes. Thunderstorms bring lightning, and blizzards form in snowy, windy regions. When a country's last port freezes, its grain shipments stop until a thaw.
- Dry forests can ignite. Wind spreads fire, rain can extinguish it and burn scars reduce harvests. Soil moisture, snow, heat and ash also affect food production.
- Eruptions send ash downwind. Strong coastal earthquakes can trigger tsunami warnings a month before the wave damages coastal settlements. Rare asteroid impacts damage a much wider area.
- Settlements lose housing and jobs according to their distance from the event. Savings and technology speed up reconstruction. World news highlights the main location while each affected settlement keeps its own record.

[See Koresport ten months after landfall.](docs/recovery.png)

## Follow power across Orra

Choose **Power** and pick a country on the globe, or follow a row in the rankings. Switch subjects to see the same country from different angles. The arrows page through the full lists.

![An invasion of Valan by Merenne, with supply coverage and trust in neighbouring countries.](docs/power.png)

- **Nations** ranks flashpoints first. Look for red convoys during invasions and blockades, amber formations during drills and parades, and crowds at protests. Mint lines show the selected country's trade agreements. Click a neighbour to see the other side of a dispute. Click the neighbour heading to page through additional relationships.
- **[Leaders](docs/leaders.png)** shows names, ages, terms, approval, corruption, temperament and priorities. Select a leader with low approval. Watch whether concessions, an early vote or a military response follows. Monarchs pass their family name to an heir. A leader facing defeat can suspend elections.
- **[Companies](docs/companies.png)** opens with the most valuable firms. Click the ranking heading **↻** to cycle through value, staff, profit, political influence, annual sales growth, global market share and unmet demand. The mint marker is the headquarters. Amber markers show branch offices. A second firm in the same country appears below the accounts.
- **Supply** on a company profile shows its customers around the globe. Amber marks the headquarters. Mint marks client districts with less than a quarter of demand unmet. Coral marks larger shortages. Click a customer to see local conditions. Choose **Accounts** to return to the financial report. A supplier link in **Nations** or **Economy** opens the company behind the worst current shortage, or the local power supplier when services are healthy.
- **History** opens the country's political and business coverage in the Chronicle. From a company it follows that registration through changes of industry. Use **Power** in the Chronicle to switch back to the local political record. A story opens the current profile for the edition you are viewing. Seek to the month of the story to see conditions at the time.

[See the compact Power view.](docs/power-small.png)

## Follow a company across centuries

A fresh world with no agent interventions produced this history. The same run can be inspected with `build/observatory --simulate 258`.

| January | Most valuable firm | Employees | Active industries |
| --- | --- | ---: | ---: |
| 1900 | Velov Bank | 175,537 | 14 |
| 1925 | Sol Electric | 253,394 | 14 |
| 1950 | Maran Foods | 432,273 | 15 |
| 2000 | Sol Payments | 44,279 | 17 |
| 2025 | Varan Cloud | 10,113 | 19 |
| 2050 | Vector Robotics | 124,659 | 20 |

**Serik Aviation** opened in Merenne in 1923. It switched to solar power in 1977. By April 2063, Serik Solar held contracts for 74% of global electricity demand. A cyberattack that month halted its operations until July. It was the primary supplier for 109 districts and the backup for three. Grid shortfalls reached at least 25% in all 112 that April. By July, no district remained above that threshold. The total electricity deficit was equivalent to the demand of 2.60 billion people. A district can have partial service, so that figure measures missing supply.

![Serik Solar offline in April 2063. Coral squares mark major shortages among the company's customers.](docs/outage.png)

The preview finds the first attack on a grid provider that interrupts demand equivalent to more than half the population. It runs the ordinary simulation from 1842 in memory. No incident, firm or outcome is inserted. The starting geography and events are deterministic. Agent missions or importing a different history can change the result.

## Watch civilisation evolve

- The calendar advances one month every 20 seconds. Click the speed beside the date to cycle through **1×**, **5×** and **20×**. Speed returns to 1× on launch. **Pause** also stops offline progress.
- Choose **Economy** and click a marker to see changes in population, housing, jobs, happiness, grain production, food access, infrastructure and research. A price index of 100 is the baseline. Orange rings indicate drought, red rings show conflict and mint rings mark survey stations.
- **Chronicle** opens the newspaper. Switch between world news and the selected place's timeline. Click a story to visit its location. **Tour** moves to each new lead story automatically. Dragging the map returns camera control to you.
- Drag the Chronicle's slider to choose an earlier month and press **View**, or jump by a year. Reviewing history suspends the live calendar. **Live** returns to the present. Agent missions still reach the live world. The archive reconstructs civilisation and monthly weather. Lighting, flights and vessel animations use a separate ambient clock.

![The Chronicle in July 1848 with the time slider and a local research expedition.](docs/chronicle.png)

### How the simulation works

The economy uses a monthly census of groups of people. A unit of grain feeds one resident for a month. Latitude, local farmland, workforce, seasons, drought and technology affect each harvest. Reserves lose grain to spoilage. Neighbouring markets exchange surpluses, subject to available roads, ports and trade pacts. In **Economy**, gold dotted lines show shipments. Faint lines show roads in the selected district at high zoom.

Households move towards open jobs and housing. The simulation reserves places before anyone moves, so a new arrival cannot migrate twice in one month. Prosperity funds homes, jobs and transport. A town earns a city charter at 80,000 people. Shrinking communities can lose their last residents. Night lights respond to population, roads and electrification.

Each capital maintains relationships with its two nearest capitals and those that chose it. The same pair shares one trust score between −100 and 100. Trust moves towards neutral each quarter. Shipments and diplomacy rebuild it. Spying, corruption, coercion and war erode it. A trade pact needs 36 trust, a defence pact needs 56, and agreements lapse below 16. Allies contribute to defence. High trust alone cannot prevent an invasion.

Food prices, housing and job shortages, corruption, inequality, occupation and war fatigue can start a protest in a city. Marches can reach the capital. Walkouts cut employment and trade, and civil war disrupts production. Leaders respond according to their priorities and willingness to take risks. Unresolved crises can bring coups, revolutions or independence.

Military budgets draw labour from farms. Readiness, troop strength, technology, allies and unrest influence a year-long campaign. Blockades and sanctions stop bilateral grain shipments. Occupation changes control of a whole district. The 128 original districts keep their names and census records. Forces, households and employment are modelled in aggregate. Animated formations show strategic orders.

### Companies and their customers

Each district can host two company headquarters. The first opens at settlement and research unlocks the second. The 29 industries have different labour needs, minimum technologies, earliest dates and demand curves. Firms weigh local resources, trade access, skills, competition and prospects against the capital and customers they would lose by switching. Established industries can survive for centuries. Three weak quarters close a foreign office. Governments can nationalise or privatise a firm. Rivals can buy contracts from a bankrupt company.

Accounts use abstract credits. Estimated value combines assets, earnings, sales, growth, industry margins and operating capacity. Orra estimates the worth of a business without simulating a stock exchange. Sales and earnings cover the trailing twelve months, or the available history for a new business. Growth compares two complete years. Ownership, employment and contracts can change independently.

Districts procure food, freight, materials, credit, electricity, medicine, data and equipment. Annual tenders are staggered across months. A firm can become the primary or backup supplier abroad without opening an office there. Investment, capacity, trade relations, incumbency and reliability influence bids. Local provision, reserve capacity and a second supplier can soften a failure. A shock encourages investment in reserves and can cost the supplier future business.

A strike, damaged headquarters, war, operational failure or simulated cyberattack can interrupt service. The direct effects reach customers that month. Businesses see the previous month's input shortages, so a power failure can eventually slow a distant customer of a data provider. Credit shortages deplete savings, logistics failures restrict grain shipments and medicine shortages increase mortality. Lost work, prices and outages affect happiness and political pressure. On the night side of the planet, a repeatable subset of settlements goes dark in proportion to the district's electricity deficit. The simulation models service contracts at district scale. It does not calculate individual power lines or trace individual households.

![Greyhaven's economy and the surrounding road network.](docs/economy.png)

### Saves and offline time

The app writes a versioned journal to `~/.meanwhile/orra-v5.json` using atomic replacement. It contains the calendar, pause state, last save time, the months when weather, Power and the current company model begin and earlier research contributions. For each mission it records the month, a numeric project ID and a ticket for the turn. The seeded simulation rebuilds earlier events from those inputs. The app leaves an unreadable journal untouched and shows a warning. Keep a copy of the journal before editing it.

When no v5 file exists, the app tries `orra-v4.json`, `orra-v3.json`, `orra-v2.json` and `orra-v1.json` in that order. It leaves the old files intact. Earlier months replay under their original rules. Previous research grants keep their original effects. Those saves lack project IDs, so a project's history starts with its first new mission. An existing v3 employer keeps its founding date, industry, sites and cash. For v3 and older worlds, the new contract and financial records start at the upgrade boundary. Progress in an older build after this point stays separate.

While the app is closed, each five minutes away adds one simulated month, up to 100 years per absence. This is calculated at launch. No background service runs while the app is closed. A journal supports 120,000 simulated months. The original reef count remains in `reef-v1`.

## Follow your projects

Connect Claude Code or Codex, then ask it to do something that uses a tool. The first tool result of a turn gives your project one mission. Click the project in the footer or choose **Projects** to see its headquarters and activity. Use **All** to find older projects. The arrows beside the title switch projects, and the arrows beside **Activity** turn the pages of the log.

![High Peak, a relief agency based in Camisbrook, with four reconstruction missions and an investment in a startup.](docs/projects.png)

Each project starts as a field team. Its first three missions decide whether it becomes a **works company**, **research institute** or **relief agency**. The most frequent type of work wins, with a three-way tie going to business. Each January the organisation can draw on its funds to back a firm, sponsor research or supply food at home, even between agent runs.

In this example, High Peak restored housing for 3,304 people in Weniholm in 1998. Four years later it invested 120 credits in Ilorbury. Select a report to visit that settlement. Mint marks headquarters and the selected destination. Amber marks other destinations on the current page. **Backed firm** opens the business in **Power**. A project can help start a new firm when a local registration is free, or invest in an existing one. The rankings track those firms separately from their sponsors. [See the compact view.](docs/projects-small.png)

### What a turn can change

The simulation chooses a mission from the date, local technology, project history and conditions on Orra. Your prompt and code play no part in the choice.

| Earliest year | New opportunities as local technology advances |
| --- | --- |
| 1842 | Expeditions and mining ventures |
| 1848 | Rail construction |
| 1900 | Factory expansion, research grants and peace talks |
| 1970 | Startup funding, satellite launches and medical research |
| 2080 | Fusion trials, orbital construction and deep-space probes |

Crises can take priority in any era. **Disaster relief** accelerates repairs in damaged settlements. **Food relief** adds a quarter of a month's grain to a hungry district. **Grid repairs** strengthen reserves and can help a struggling supplier recover sooner. Reports preserve the measured change at the time. You can follow those missions in the Chronicle and revisit the project at an earlier date.

### Find the same project again

Claude Code and Codex share a project when they run in the same Git checkout and use the same Orra. The hook resolves the working directory and looks up the nearest `.git` marker. Outside Git it uses the directory itself. If the provider omits a usable directory, the identity lasts for that conversation.

From any directory, run the executable with `--project` to see its fictional name and number. This lookup leaves the world untouched.

```sh
~/code/bodgelabs/meanwhile/build/observatory --project
```

Moving a checkout or using a separate worktree normally creates another identity. To share one identity across directories, set the same `MEANWHILE_PROJECT` value in the environment of each agent and the lookup command **before the first mission**. For instance, run `export MEANWHILE_PROJECT=atlas` in each of the relevant terminals before starting the agents. This selects the same project within one world. It cannot merge old histories or synchronise separate saves.

## Watch agents from orbit

Click **Demo voyage** or press **D** in World view. Two research vessels light up links between Greyhaven and partner settlements in other countries. Click a vessel in the footer to visit its partner. Amber marks a recent permission request. The links represent communications with the team abroad. They do not plot shipping routes.

![Two agent connections on the globe and their live statuses below it.](docs/agents.png)

[See six simultaneous voyages in the compact window.](docs/compact.png) In the compact layout, hover over a numbered agent to reveal its vessel name.

**Greyhaven** opens the port's animated close-up. The lighthouse sweeps the bay, gulls cross the headland and a ferry runs between islands. Three separate voyages with tool activity chart the reef, opening a shorter ferry route. Choose **World** to return to your previous view. Greyhaven is the first place with its own local scene.

![Greyhaven at sunset. Petrel surveys the reef while Kestrel signals a permission request.](docs/greyhaven.png)

The demo repeats every 32 seconds. Its discoveries stay separate from the real chart and project histories. The underlying calendar still advances. A real event ends the demo. You can also start directly in demo mode with `build/observatory --demo`.

## Connect your agents

Keep the app in its intended location before connecting. Hooks refer to the absolute path of the executable that installed them.

1. Open **Connections** and select **Claude Code** or **Codex**.
2. Review the settings file and command, then click **Connect**. This adds user-level hooks across your local projects.
3. For Codex, review and trust the commands in its Hooks settings or the CLI's `/hooks` menu. Existing policy still applies.
4. Start a new local session and ask the agent to use a tool. Select **Close**, then **Projects** to see its first mission. Approve any requests in your coding tool.
5. Before moving or removing the app, open the same panel and choose **Disconnect**.

You can use the standalone executable instead. Use the same executable to connect and disconnect. The CLI commands write settings immediately.

```sh
build/observatory connect claude
build/observatory connect codex
build/observatory
```

```sh
build/observatory disconnect claude
build/observatory disconnect codex
```

The installer merges [Claude Code hooks](https://code.claude.com/docs/en/hooks) into `~/.claude/settings.json` and [Codex hooks](https://learn.chatgpt.com/docs/hooks) into `~/.codex/hooks.json`. It honours `CLAUDE_CONFIG_DIR` and `CODEX_HOME` in its own environment. For a custom profile launch from the same shell as your agent. Changes can reformat JSON. The installer refuses invalid JSON, symlinked settings files and conflicting Meanwhile commands. A moved or manually edited command may need manual removal.

### How to read live activity

| Signal | Result |
| --- | --- |
| `UserPromptSubmit` | A live slot opens for the conversation. |
| `PostToolUse` | The first accepted result in the turn funds one mission. More tools in the same turn give no extra missions. |
| `PermissionRequest` | Amber marks a recent request. The host may have already resolved it. |
| `Stop` | The turn has finished. This says nothing about test results. |
| `Interrupt` or Claude's `StopFailure` | The conversation shows an interruption or error. Completed contributions remain in the world. |
| Three minutes of silence | The status shows when the last event arrived. |

Six conversations fit in the footer. When it fills up, a new conversation can take the oldest inactive slot. Projects remain in the directory after their conversations leave. The first three qualifying turns also chart Greyhaven's reef.

### Local data and limits

- The `--hook` entry point reads the provider's JSON from standard input, up to 4 MiB. This can include private code and prompts. Only the provider, event kind and numeric identifiers for the project, session and turn reach the app. These IDs use local, deterministic hashes. They are pseudonyms and someone who guesses a directory can compute its ID. The hook checks for Git markers without opening project files or transcripts. It discards the input. It replies with an empty JSON object.
- The window listens on a local Unix socket at `~/.meanwhile/fleet.sock`. This directory also holds a lock, the world journal and the reef survey count. Use the same absolute `MEANWHILE_HOME` for the window and hook processes to isolate another instance. No account or network service is required.
- Delivery is best effort. Events sent while the window is closed are discarded. Background hooks can arrive late. A saved ticket prevents a retry with the same provider, session and turn IDs from duplicating a mission after restart. If the provider omits the turn ID, detection relies on the live conversation and can miss repeats across restarts.
- Development checks cover synthetic payloads, native window controls, real Unix sockets and disposable settings files. Live client compatibility still needs testing. The first build targets local interactive sessions on Apple Silicon.

## Build from source

Use [Blood 0.0.26](https://github.com/anomalyco/blood/releases/tag/v0.0.26), macOS 15 or later on Apple Silicon, and a Clang toolchain with C23 and `#embed` support for Blood's [native UI package](https://github.com/anomalyco/blood/tree/v0.0.26/pkg/ui). With older Apple Command Line Tools, this project was verified using Homebrew LLVM 21.

```sh
# Only when using a local compiler in .tools
export PATH="$PWD/.tools:$PATH"

# Only when using Homebrew LLVM 21
export BLOOD_CC="$(brew --prefix llvm@21)/bin/clang"
export SDKROOT="$(xcrun --show-sdk-path)"

blood pkg fetch
blood check
blood lint
blood test
mkdir -p build
blood build -o build/observatory
blood run meanwhile.bundle.main -- --observatory
codesign --force --sign - "build/Meanwhile Observatory.app"
open "build/Meanwhile Observatory.app"
```

Local ad-hoc signing is for development. The app has no distribution signature or notarisation. Rebuild the bundle after changing the executable.

### Inspect a frame

```sh
build/observatory --postcard build/harbour.png
build/observatory --preview build/planet.png
build/observatory --preview-demo build/agents.png
build/observatory --preview-compact build/compact.png
build/observatory --preview-hidden build/quiet.png
build/observatory --preview-borders build/atlas.png
build/observatory --preview-harbour build/greyhaven.png
build/observatory --preview-chronicle build/chronicle.png
build/observatory --preview-economy build/economy.png
build/observatory --preview-power build/power.png
build/observatory --preview-power-small build/power-small.png
build/observatory --preview-leaders build/leaders.png
build/observatory --preview-companies build/companies.png
build/observatory --preview-outage build/outage.png
build/observatory --preview-projects build/projects.png
build/observatory --preview-projects-small build/projects-small.png
build/observatory --preview-weather build/weather.png
build/observatory --preview-hurricanes build/hurricanes.png
build/observatory --preview-fronts build/fronts.png
build/observatory --preview-recovery build/recovery.png
```

The postcard contains the harbour alone. The previews use Blood's native offscreen renderer at the window size for each view. The hurricane sheet captures the first six hurricanes at the same age, zoom and local solar time in a fresh simulation. The second sheet catches thunderstorms during lightning flashes. None of these commands install hooks.

## Performance and simulation checks

Run these against a release build. These commands use fresh worlds.

```sh
build/observatory --simulate 100
build/observatory --benchmark
build/observatory --study-projects
```

The first command advances a fresh Orra by 1 to 1,000 years. It reports the most valuable firms, sector diversity, major outages, recoveries, political events and weather damage. It checks the population equation every month. At least every decade it reconciles trade, national totals, contracts, financial records and company payrolls and checks that each diplomatic relationship is unique. The benchmark uses a temporary directory and a native 1,180 × 830 offscreen window. It measures frame time, worker computation, atomic saving, weather texture preparation and the time to adopt a completed census. The project study runs 24 projects across three centuries, checks for duplicate missions and compares every activity report after a save and replay. [See benchmark results and limitations](docs/performance.md).

## Inside the project

All application and packaging code is Blood. The only direct packages are Blood's `ui`, `image` and `noise`. The first-party UI package supplies its native platform host. The standard library handles JSON, filesystem operations, IPC, clocks, hashing and tests.

| Files | Responsibility |
| --- | --- |
| `world.blood`, `terrain.blood` | Spherical terrain, borders, place names and population |
| `orbit.blood`, `traffic.blood` | Projection, lighting, picking, labels, flights and agent links |
| `observatory.blood`, `latitude.blood` | World overview, population chart, navigation and agent activity |
| `atlas.blood` | Globe input, directory and inspection panel |
| `civilisation.blood`, `economy.blood`, `politics.blood` | Monthly simulation, census and annual government decisions |
| `civic.blood`, `diplomacy.blood` | Leaders, public pressure, treaties, armed forces and campaigns |
| `industry.blood`, `enterprise.blood` | Company strategy, investment, valuation, jobs, lobbying and branches |
| `supply.blood` | Service tenders, production, disruption, reserves and recovery |
| `power_panel.blood`, `power_map.blood`, `bulletin.blood` | Rankings, profiles, political map activity and headlines |
| `history.blood`, `chronicle.blood` | Background worker, journal, historical replay and newspaper |
| `atmosphere.blood`, `hazards.blood` | Climate, disasters, damage and repairs |
| `clouds.blood`, `weather_art.blood` | Procedural clouds, storm motion and surface effects |
| `weather_panel.blood`, `weather_study.blood` | Tracking controls, forecasts and comparison images |
| `benchmark.blood` | Performance and century checks |
| `fleet.blood`, `identity.blood` | Conversation state, project names, turn tickets and reef progress |
| `missions.blood`, `mission_study.blood` | Mission selection, effects, annual spending and replay checks |
| `projects.blood` | Project directory, activity reports and map |
| `hooks.blood`, `settings.blood` | Local event transport and reversible configuration |
| `paint.blood`, `coast.blood`, `harbour.blood` | Procedural scenery, light, water and ship animation |
| `desktop.blood`, `main.blood` | Window, controls, demo, persistence and CLI |
| `bundle.blood` | Mac application bundle and icon |

Live Claude Code and Codex event sequences and resource use over a full working day still need testing.
