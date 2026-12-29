<img src="brand/meanwhile.svg" width="80" alt="">

# Meanwhile

Watch a fictional planet while Claude Code and Codex work. Follow a camp from its first hearth to its first satellite, see which societies prosper or lose knowledge, and give [your projects](#follow-your-projects) a lasting home there.

![Talen in 10,000 BCE with 16 camps, campfires on the globe and a latitude census.](docs/origins.png)

## Open Meanwhile

On Apple silicon with macOS 15 or later, use the Mac ZIP from a [release](CONTRIBUTING.md#release) or [build from source](#build-from-source). Check the release notes for signing status. Verify the ZIP with its companion checksum, then unzip and move **Meanwhile.app** to Applications before connecting agents. macOS may block ad hoc signed downloads.

The standard macOS app is `build/Meanwhile.app`. If you connected agents in the experimental Observatory build, disconnect them there before switching and reconnect in Meanwhile. Both builds use the same lock, socket and saved world. Keep your existing world directory. The planet takes a few seconds to generate at launch.

### Choose a theme

Every new world starts with **Blood** selected, whether you choose Origins, Industrial or Modern. Pick **Meanwhile** on the creation screen to start with the original theme. The app saves the choice in `theme-v1` when you create the world and restores it when you reopen it.

Switch with the buttons below the globe or press **T**, even while paused or reviewing the archive.

- [**Blood**](docs/origins.png) uses the [Blood](https://blood-lang.org/) palette, crimson highlights and monospaced numbers.
- [**Meanwhile**](docs/meanwhile.png) restores the original navy background, mint highlights, rounded controls and proportional type.

Both themes share the same simulation. Terrain, weather and rare minerals keep their own colours.

### Create a world

On first launch choose a starting point. Existing worlds resume directly.

| Start | Date | What you inherit |
| --- | --- | --- |
| **Origins** | 10,000 BCE | 16 camps with a few dozen people each. The remaining sites are uninhabited. |
| **Industrial** | January 1842 | 128 countries, 1,152 cities including capitals and 11,136 towns. |
| **Modern** | January 2000 | The Industrial world after the worker simulates 158 years. You can rewind to 1842. |

The first launch offers a new seed. Pick **Randomise**, enter a number from 1 to 999,999,999, or use **0** to follow the examples from classic Orra in this guide. Choose **Create world**, then open **Connections** to review and enable your agents. You can watch a world without connecting anything.

![First launch with seed 3751 and the world Talen](docs/create.png)

Share the starting point and the number in **Chronicle → Newspaper → Records** to reproduce the initial planet on the same build. Different seeds change land, islands, mountains, rainfall, settlement patterns, names, resources, governments and ruling families. Industrial and Modern show local traditions and languages in Atlas. Origins shows each settlement’s first recorded occupation and its region’s current age.

### From campfires to orbit

In **Origins**, discoveries set the pace. Each of 128 regions can learn, lose and recover skills. The map gives them 12,288 possible settlement sites. The same seed and the same sequence of inputs reproduce a timeline on the same build.

Click the age in **World** to open [**Peoples**](docs/ages.png). Each bar counts occupied regions and links to the largest one in its group. In **Atlas**, select a settlement and click **Region** to explore its history.

| Tab | What to look for |
| --- | --- |
| [People](docs/society.png) | Births, deaths, migration and an ageing population. Hunger, epidemics and access to medicine change survival. A colony can keep its language, religion and customs as borders shift around it. |
| [Trade](docs/trade.png) | Follow a trading house into the industrial economy. Currencies, tariffs, debt and job losses affect living standards. A bank run can spread to places that rely on the same lender. |
| [Land](docs/land.png) | Clearing forests, burning fuel and mining can degrade farmland and water supplies. Warming affects weather. Rising seas put low-lying homes at risk, and coastal works can protect them. |
| [Mines](docs/minerals-small.png) | Select a material to compare reserves, extraction, shipments and local use. Follow a supplier to its source. A deposit can run out. |
| [Ideas](docs/ideas-small.png) | See the latest local technique in each of 12 disciplines. The 216 techniques have prerequisites. Skills in one field can unlock work in another. |

**Peoples → Rare ores** maps three scarce resources. Each occurs in just one or two of the 128 regions on a planet. Those regions can change hands. The map shows the geology even before a society learns how to mine it.

![Rare deposits on Talen. Belia and Isheth hold the world's Bloodinium.](docs/rare.png)

- **Bloodinium** helps electronics research, chipmakers and machine learning. It can substitute for rare earths in computing.
- **Tidestone** favours shipping and lets some regions power early machines with water even when their local catchment is small.
- **Sunglass** helps solar firms and increases the share of clean energy where solar technology is available.

A mining region can sell a resource before it can use it. On Talen in January 2133, Belia exported all three lots of Bloodinium it mined that year. Stocks and shipments are measured in lots, an abstract regional quantity. Routes, sanctions and invasions affect which buyers receive them. None of the three rare materials is required to advance.

![Nine ages coexist in Talen, 150 years after the first region mechanised.](docs/mixed.png)

On seed 3751 with no missions, Talen first mechanised in 1983. By January 2133, 13 inhabited regions still used stone tools and one had reached computing. [See the compact layout](docs/mixed-small.png) or [visit Belana’s research panel](docs/research.png). **Local age** in Atlas opens this view. Regions with both spaceflight and machine learning count once in the AI row. Their local panels show both discoveries.

Food, ore, roads, trade and population shape which discoveries a society can use. Water mills can drive the first machinery directly. Fuel deposits or trade can support steam engines. Merchants can establish trading houses before the first factory. Migrants, trading partners, rulers and spies spread knowledge. Damage, prolonged war, hunger and blackouts can cost a region a skill. Businesses that depend on it can close.

After computing, two paths open independently. Spaceflight needs materials, transport, power and access to motors or a steel industry. Machine learning needs laboratories, power, network access and chips. A supplier can be local or abroad. Interruptions can stall research. Look for hearths and satellites together on the night side. Flights in **Atlas** need a working carrier and at least two powered cities in regions with electricity.

| First discovery anywhere | Time per step from then on |
| --- | --- |
| Starting camps | 100 years |
| Cultivation | 10 years |
| Bronze casting | 5 years |
| Water mills | 1 year |
| Mechanisation | 1 month |

Each early step samples one season and resolves its storms. The first mechanised region starts monthly accounting, detailed diplomacy and **Power** for the whole planet. Other regions keep their own knowledge. Later losses leave the clock at its finest scale so contracts and archived dates stay consistent. The sequence through computers and the possible inventions are defined in Blood. Their timing depends on the simulation.

In [100 worlds without agent input](docs/performance.md#origins-experiment), the earliest mechanisation was in 377 CE and the latest in 2815 CE. The simulation models a fictional history. It uses fixed districts with changing rulers, approximate age groups and economic indices. The industrial transition changes the time scale for all regions. Research tracks the years that pass, including fractional work carried into the next step. Industrial and [Modern](docs/modern.png) keep their established calendars.

Use a separate absolute directory for a second world. For example, launch `MEANWHILE_HOME="$HOME/.meanwhile-talen" build/meanwhile` and enter `3751`. Use that same home in the terminal launching your agents. Previously saved worlds skip creation.

**World** shows the planet, its current census and one story. Hover over the latitude chart to see how many people live in each three-degree band. Click a bar to visit its largest settlement. Click the country, city or town count to browse those places. The change shows global growth or decline over the last step. Select the lead story to track an active storm or visit the place in the news.

**Eco** lowers the redraw rate while the world keeps running. Minimising the window suspends painting. The menu bar button brings the window back. Dragging the globe takes priority over idle pacing.

**Hide UI** or **H** expands the globe across the window. The return button fades after four seconds. Move the pointer to the upper left, press **H** again or use **Escape** to restore the controls. [See the globe on its own.](docs/quiet.png)

## Explore the world

- Drag or use the arrow keys to turn the globe. Scroll or use **+** and **−** to zoom. **Orbit** returns to the rotating world view.
- Look for [beaches, shallows and cloud edges at 18×](docs/zoom.png). On the [night side](docs/night.png), settlement lights respond to population and power cuts. The street patterns illustrate local activity. They do not represent individual buildings or roads in the simulation.
- Switch to **Atlas** to see place names and flights. Click a marker to inspect a place, or click a label to move closer. Capitals appear first, followed by other cities at 1.65× and towns at 3.4×. Click land between markers to select a nearby settlement in that country.
- Toggle **Borders** for a political map. Uppercase map labels name countries at their capitals. In **Atlas**, choose **Countries** to browse the directory, then **All places** to see every settlement in the selected country.
- Search by the beginning of a country, city or town name. Try `Faran`, `Fenelton` or `Greyhaven`. **Explore** jumps to a place in another country.
- **Next flight** centres the camera on one of 512 scheduled flights. **Destination** takes you to the arrival city.
- **F** toggles full screen. Pause with **Space** or the button beside the date. This freezes the planet, clouds, flights and ambient animation. Agent events still arrive.

![The political map around the port of Greyhaven in Faran.](docs/atlas.png)

## Follow a storm

Choose **Weather** at the top of the window. Click a storm in the list or click its eye. The view frames the storm and its destination. The orange dashes show the forecast track. Click land to inspect a nearby settlement's temperature, wind, precipitation and cloud cover.

On an Industrial start with seed 0, **Hurricane Alba** forms in January 1842 over 34°C water. It reaches **Koresport** in May, about 80 seconds after the world starts at 1× speed. Leave the panel open at landfall to see how much housing the town must restore. **Local history** shows the warning, damage and eventual completion of repairs. You can revisit the same months in the Chronicle.

![Hurricane Alba approaching Koresport in February 1842, with a forecast track and other active systems.](docs/weather.png)

Compare [six hurricanes at the same scale](docs/hurricanes.png). Galen is compact, Soren has long, sweeping rainbands and Kato has a wide eye. A storm's birthplace, destination and start month give it a repeatable shape. Its core turns faster than its outer bands, the spiral reverses across the equator, and the clouds stretch and break up after landfall. Wind speed influences size alongside those individual traits. Two storms with similar winds can cover different areas.

[Thunderstorms, blizzards, wildfires and eruptions](docs/fronts.png) have their own cloud shapes and motion. Look for lightning along the storm front, windblown snow and ash drifting away from a vent. The width of the visible clouds is separate from the distance used to calculate damage.

In monthly play the atmosphere updates once per simulated month on a 128 × 64 grid. The renderer moves storms and clouds between updates. This is a stylised climate model. A hurricane takes four simulated months to cross the ocean so there is time to follow it. The global temperature anomaly reflects long-term warming, technological development, climate cycles and temporary cooling after eruptions or impacts.

- Warm, humid oceans can produce hurricanes. Thunderstorms bring lightning, and blizzards form in snowy, windy regions. When a country's last port freezes, its grain shipments stop until a thaw.
- Dry forests can ignite. Wind spreads fire, rain can extinguish it and burn scars reduce harvests. Soil moisture, snow, heat and ash also affect food production.
- Eruptions send ash downwind. Strong coastal earthquakes can trigger tsunami warnings a month before the wave damages coastal settlements. Rare asteroid impacts damage a much wider area.
- Settlements lose housing and jobs according to their distance from the event. Savings and technology speed up reconstruction. World news highlights the main location while each affected settlement keeps its own record.

[See Koresport ten months after landfall.](docs/recovery.png)

## Follow power across Orra

Choose **Power** and pick a country on the globe, or follow a row in the rankings. Switch subjects to see the same country from different angles. The arrows page through the full lists.

![An invasion of Valan by Merenne, with supply coverage and trust in neighbouring countries.](docs/power.png)

- **Nations** ranks flashpoints first. Look for red convoys during invasions and blockades, amber formations during drills and parades, and crowds at protests. Lines in the theme accent colour show the selected country's trade agreements. Click a neighbour to see the other side of a dispute. Click the neighbour heading to page through additional relationships.
- **[Leaders](docs/leaders.png)** shows names, ages, terms, approval, corruption, temperament and priorities. Select a leader with low approval. Watch whether concessions, an early vote or a military response follows. Monarchs pass their family name to an heir. A leader facing defeat can suspend elections.
- **[Companies](docs/companies.png)** opens with the most valuable firms. Click the ranking heading **↻** to cycle through value, staff, profit, political influence, annual sales growth, global market share and unmet demand. The marker in the theme accent colour shows the headquarters. Amber markers show branch offices. A second firm in the same country appears below the accounts.
- **Supply** on a company profile shows its customers around the globe. Amber marks the headquarters. The theme accent marks client districts with less than a quarter of demand unmet. Coral marks larger shortages. Click a customer to see local conditions. Choose **Accounts** to return to the financial report. A supplier link in **Nations** or **Economy** opens the company behind the worst current shortage, or the local power supplier when services are healthy.
- **History** opens the country's political and business coverage in the Chronicle. From a company it follows that registration through changes of industry. Use **Power** in the Chronicle to switch back to the local political record. A story opens the current profile for the edition you are viewing. Seek to the month of the story to see conditions at the time.

[See the compact Power view.](docs/power-small.png)

## Follow a company across centuries

An Industrial start with seed 0 and no agent interventions produced this history. The same run can be inspected with `build/meanwhile --simulate 258`.

| January | Most valuable firm | Employees | Active industries |
| --- | --- | ---: | ---: |
| 1900 | Velov Bank | 183,796 | 14 |
| 1925 | Solan Electric | 309,205 | 14 |
| 1950 | Cadell Foods | 321,363 | 15 |
| 2000 | Velov Solar | 245,583 | 17 |
| 2025 | Veris Cloud | 24,251 | 18 |
| 2050 | Veris Biotech | 233,299 | 20 |

**Verov Rail** opened in Ulunbay in 1894. It switched to solar power in 1976. In September 2009, Verov Solar supplied 73% of contracted world electricity demand. A cyberattack interrupted operations through October. Of its 106 primary and five backup districts, 106 experienced shortages of at least 25%. The shortfall was equivalent to the demand of 2.33 billion people. By November, no district remained above the threshold.

![Verov Solar offline in September 2009, with coral markers for large shortages.](docs/outage.png)

The preview finds the first attack on a grid provider that interrupts demand equivalent to more than half the population. It runs the ordinary simulation from 1842 in memory. No incident, firm or outcome is inserted. The starting geography and events are deterministic. Agent missions or importing a different history can change the result.

## Watch civilisation evolve

- A step takes 20 seconds at **1×**. Click the speed by the date to cycle through **1×**, **5×**, **20×** and **0.1×**. Origins adds **100×** after 20× and starts each session at **5×**. At 5×, 1,200 steps take about 80 minutes. The date you reach depends on what the world has discovered. Other worlds start at 1×. **Pause** also stops offline progress.
- Choose **Economy** and click a marker to see changes in population, housing, jobs, happiness, grain production, food access, infrastructure and research. A price index of 100 is the baseline. Orange rings indicate drought, red rings show conflict and mint rings mark survey stations.
- **Chronicle** opens the newspaper. Switch between world news and the selected place's timeline. Click a story to visit its location. **Tour** moves to each new lead story automatically. Dragging the map returns camera control to you.
- Drag the Chronicle's slider to choose an earlier date and press **View**, or jump by an early step or a year. Reviewing history suspends the live calendar. **Live** returns to the present. Agent missions still reach the live world. The archive reconstructs civilisation and monthly weather. Lighting, flights and vessel animations use a separate ambient clock.

![The Chronicle in July 1848 with the time slider and a local research expedition.](docs/chronicle.png)

### Read the local newspaper

Open **Chronicle → Newspaper**. **Briefing** covers developments since the last session, bringing followed subjects and project stories to the front. Click the message in the idle footer after time away for a shortcut. **News** covers the last 12 steps, a year in monthly play. Click **Follow** in Atlas, Power or Projects to add a place, country, leader, firm or project to **Following**. Click **Following** on the same profile to remove it. The list is stored in `watch.json`.

![A personalised edition of the Talen Times after five years away](docs/press.png)

**Records** tracks the most housing lost in one settlement, the longest completed war, peak company value and a country with the longest continuous independence. **Houses** tracks generations of political office, hereditary succession and privately held business influence. Powerful commercial families can increase corruption when relatives hold office.

![World records on seed 3751](docs/records.png)

Drag the Chronicle slider, then choose **Play** to follow a political time lapse in annual steps. **Stop** holds a past edition. **Live** returns to the present.

### How the simulation works

After the first region mechanises, the economy uses a monthly census of groups of people. A unit of grain feeds one resident for a month. Latitude, local farmland, workforce, seasons, drought and technology affect each harvest. Reserves lose grain to spoilage. Neighbouring markets exchange surpluses, subject to available roads, ports and trade pacts. In **Economy**, gold dotted lines show shipments. Faint lines show roads in the selected district at high zoom.

Households move towards open jobs and housing. The simulation reserves places before anyone moves, so a new arrival cannot migrate twice in one month. Prosperity funds homes, jobs and transport. A town earns a city charter at 80,000 people. Shrinking communities can lose their last residents. Night lights respond to population, roads and electrification.

Each capital maintains relationships with its two nearest capitals and those that chose it. The same pair shares one trust score between −100 and 100. Trust moves towards neutral each quarter. Shipments and diplomacy rebuild it. Spying, corruption, coercion and war erode it. A trade pact needs 36 trust, a defence pact needs 56, and agreements lapse below 16. Allies contribute to defence. High trust alone cannot prevent an invasion.

Food prices, housing and job shortages, corruption, inequality, occupation and war fatigue can start a protest in a city. Marches can reach the capital. Walkouts cut employment and trade, and civil war disrupts production. Leaders respond according to their priorities and willingness to take risks. Unresolved crises can bring coups, revolutions or independence.

Military budgets draw labour from farms. Readiness, troop strength, technology, allies and unrest influence a year-long campaign. Blockades and sanctions stop bilateral grain shipments. Occupation changes control of a whole district. The 128 original districts keep their names and census records. Forces, households and employment are modelled in aggregate. Animated formations show strategic orders.

### Companies and their customers

Each district can host two company headquarters. In Origins, a trading house can carry its registration into the monthly economy. Local discoveries and resources determine which of the 29 industries can operate. Industrial and Modern also apply minimum dates and historical demand curves. Firms weigh local resources, trade access, skills, competition and prospects against the capital and customers they would lose by switching. Established industries can survive for centuries. Three weak quarters close a foreign office. Governments can nationalise or privatise a firm. Rivals can buy contracts from a bankrupt company.

Accounts use abstract credits. Estimated value combines assets, earnings, sales, growth, industry margins and operating capacity. Orra estimates the worth of a business without simulating a stock exchange. Sales and earnings cover the trailing twelve months, or the available history for a new business. Growth compares two complete years. Ownership, employment and contracts can change independently.

Districts procure food, freight, materials, credit, electricity, medicine, data and equipment. Annual tenders are staggered across months. A firm can become the primary or backup supplier abroad without opening an office there. Investment, capacity, trade relations, incumbency and reliability influence bids. Local provision, reserve capacity and a second supplier can soften a failure. A shock encourages investment in reserves and can cost the supplier future business.

A strike, damaged headquarters, war, operational failure or simulated cyberattack can interrupt service. The direct effects reach customers that month. Businesses see the previous month's input shortages, so a power failure can eventually slow a distant customer of a data provider. Credit shortages deplete savings, logistics failures restrict grain shipments and medicine shortages increase mortality. Lost work, prices and outages affect happiness and political pressure. On the night side of the planet, a repeatable subset of settlements goes dark in proportion to the district's electricity deficit. The simulation models service contracts at district scale. It does not calculate individual power lines or trace individual households.

![Greyhaven's economy and the surrounding road network.](docs/economy.png)

In Industrial and Modern, further research can unlock water recycling from 2100, grid storage from 2150, orbital logistics from 2240 and regenerative medicine from 2380. These affect grain preservation, electricity reserves, transport and medical supplies. In Origins, advanced research can unlock them in any year. Orbital logistics also requires local spaceflight.

### Saves and offline time

The app writes the seed, calendar, pause state, migration dates, grants and mission inputs to `orra-v6.json` using atomic replacement. The default directory is `~/.meanwhile-origins` for Meanwhile Origins and `~/.meanwhile` for the standard build. It keeps a last-known-good `.bak` on startup, annually and ahead of new live contributions. If the main journal is unreadable and the backup passes validation, the app saves the damaged bytes separately before restoring the backup. If both fail it leaves the files alone and shows a warning. Copy the whole directory before editing anything.

The worker compresses each complete batch of 128 missions and grants. The latest incomplete batch stays readable as JSON. Completed batches stay inside the same file and survive restarts without recompression. Each save still replaces the whole file atomically. Both the journal and its backup can be read independently.

Existing v6 journals upgrade on save once they reach 128 inputs. The filename stays `orra-v6.json` and the compressed journal uses a version 7 wrapper. **Use this build or newer for compressed worlds.** Older builds may try to restore an earlier backup. When no journal or backup exists, Meanwhile tries v5 through v1 in descending order and leaves the original files intact. Earlier months retain their original simulation rules. Old surveys remain grants, and v5 projects retain their identities. New legacy effects begin after the saved month.

Every 1,200 steps the worker packs the full simulation state and stores newspaper fields in matching columns before gzip compression. It keeps every story in order, including exact dates, signed amounts and links to project reports. Origins uses journal versions 8 and 9 in the same filename. Only open these saves with an Origins-aware build. Meanwhile rebuilds incompatible binary checkpoints from journal inputs. **Earlier experimental Origins saves can produce different dates and outcomes on replay.** Start a fresh world to see the new progression from the first camp. The live paper keeps at least the latest century, project reports and historic records. Seek to a date to reopen an older edition. A stale, missing or damaged checkpoint falls back to earlier data or a full replay. These checkpoints are disposable. The journal is authoritative.

Every five minutes away adds one step, up to 1,200 steps per absence. No service runs while the app is closed. The calendar guard is 120 million steps. Compression slows disk growth. The journal accepts up to 64 MiB on disk and 4,194,304 inputs. If a save would exceed either limit, the worker reports a save error and keeps the previous file. Project reports and mission inputs still grow in memory.

## Follow your projects

Connect Claude Code or Codex, then ask it to do something that uses a tool. The first tool result of a turn gives your project one mission. Click the project in the footer or choose **Projects** to see its headquarters and activity. Use **All** to find older projects. The arrows beside the title switch projects, and the arrows beside **Activity** turn the pages of the log.

![High Peak, a relief agency based in Camisbrook, with four reconstruction missions and an investment in a startup.](docs/projects.png)

In Origins, a project starts at an inhabited hearth and can gather food, trade seeds, make tools, build schools and help spread printing. A project keeps its identity, home and reports as its own region industrialises. Projects in an industrialised region can take on work such as railway construction, research grants and peace talks. Computing opens startup and medical work. Spaceflight opens satellite launches, orbital construction and probes.

In monthly play each new project starts as a field team. Its first three missions decide whether it becomes a **works company**, **research institute** or **relief agency**. The most frequent type of work wins, with a three-way tie going to business. Each January the organisation can draw on its funds to back a firm, sponsor research or supply food at home, even between agent runs.

In this example, High Peak restored housing for 3,500 people in Taluncrest in 1998. Four years later it invested 120 credits in Ilorbury. Select a report to visit that settlement. The theme accent marks headquarters and the selected destination. Amber marks other destinations on the current page. **Backed firm** opens the business in **Power**. A project can help start a new firm when a local registration is free, or invest in an existing one. The rankings track those firms separately from their sponsors. [See the compact view.](docs/projects-small.png)

Missions build reputation. After five qualifying runs, the host community gets a named viaduct, academy or hospital. It can keep adding jobs, research or housing while funds last. The project earns national recognition at 70 reputation. Shared work in a district can produce an alliance or rivalry. These relationships can affect local investment, employment and trust between neighbouring governments. A startup founded by a project retains its link through industry changes. A project receives a historic entry if its firm reaches half of its market at an annual review.

### What a turn can change

Missions depend on local discoveries, project history and conditions in the world. Your prompt and code play no part in the choice. The following earliest dates apply only to Industrial and Modern.

| Earliest year | New opportunities as local technology advances |
| --- | --- |
| 1842 | Expeditions and mining ventures |
| 1848 | Rail construction |
| 1900 | Factory expansion, research grants and peace talks |
| 1970 | Startup funding, satellite launches and medical research |
| 2080 | Fusion trials, orbital construction and deep-space probes |

In monthly play crises can take priority. **Disaster relief** accelerates repairs in damaged settlements. **Food relief** adds a quarter of a month's grain to a hungry district. **Grid repairs** strengthen reserves and can help a struggling supplier recover sooner. Reports preserve the measured change at the time. You can follow those missions in the Chronicle and revisit the project at an earlier date.

### Find the same project again

Claude Code and Codex share a project when they run in the same Git checkout and use the same Orra. The hook resolves the working directory and looks up the nearest `.git` marker. Outside Git it uses the directory itself. If the provider omits a usable directory, the identity lasts for that conversation.

From any directory, run the executable with `--project` to see its fictional name and number. This lookup leaves the world untouched.

```sh
~/code/bodgelabs/meanwhile/build/meanwhile --project
```

Moving a checkout or using a separate worktree normally creates another identity. To share one identity across directories, set the same `MEANWHILE_PROJECT` value in the environment of each agent and the lookup command **before the first mission**. For instance, run `export MEANWHILE_PROJECT=atlas` in each of the relevant terminals before starting the agents. This selects the same project within one world. It cannot merge old histories or synchronise separate saves.

## Watch agents from orbit

Click **Demo voyage** or press **D** in World view. Two research vessels light up links between Greyhaven and partner settlements in other countries. Click a vessel in the footer to visit its partner. Amber marks a recent permission request. The links represent communications with the team abroad. They do not plot shipping routes.

![Two agent connections on the globe and their live statuses below it.](docs/agents.png)

[See six simultaneous voyages in the compact window.](docs/compact.png) In the compact layout, hover over a numbered agent to reveal its vessel name.

**Greyhaven** opens the port's animated close-up. The lighthouse sweeps the bay, gulls cross the headland and a ferry runs between islands. Three separate voyages with tool activity chart the reef, opening a shorter ferry route. Choose **World** to return to your previous view. Greyhaven is the first place with its own local scene.

![Greyhaven at sunset. Petrel surveys the reef while Kestrel signals a permission request.](docs/greyhaven.png)

The demo repeats every 32 seconds. Its discoveries stay separate from the real chart and project histories. The underlying calendar still advances. A real event ends the demo. You can also start directly in demo mode with `build/meanwhile --demo`.

## Connect your agents

Keep the app in its intended location before connecting. Hooks refer to the absolute path of the executable that installed them.

1. Open **Connections** and select **Claude Code** or **Codex**.
2. Review the settings file and command, then click **Connect**. This adds user-level hooks across your local projects.
3. For Codex, review and trust the commands in its Hooks settings or the CLI's `/hooks` menu. Existing policy still applies.
4. Start a new local session and ask the agent to use a tool. Select **Close**, then **Projects** to see its first mission. Approve any requests in your coding tool.
5. Before moving or removing the app, open the same panel and choose **Disconnect**.

You can use the standalone executable instead. Use the same executable to connect and disconnect. The CLI commands write settings immediately.

```sh
build/meanwhile connect claude
build/meanwhile connect codex
build/meanwhile
```

```sh
build/meanwhile disconnect claude
build/meanwhile disconnect codex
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
- Tool results also enter a private local inbox before socket delivery. While Meanwhile is closed, a qualifying turn waits for the next launch. It is credited in the resumed world. The worker also checks the inbox every five seconds and removes tickets after saving. The socket still carries transient status changes. One ticket per turn prevents duplicate credit. Where a provider omits turn IDs, the prompt event creates a local substitute. Missing or out-of-order prompts can still affect attribution. The inbox stores numeric IDs, provider, signal and timing. Temporary session associations expire after a day when the inbox is serviced.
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
blood check main.blood
blood lint main.blood
blood test --release
mkdir -p build
blood build --release -o build/meanwhile
blood run meanwhile.bundle.main
codesign --force --sign - "build/Meanwhile.app"
open "build/Meanwhile.app"
```

The local build uses an ad hoc signature and has no Apple notarisation. Rebuild the bundle after changing the executable.

### Run a separate world with Meanwhile Origins

All three starting eras are available in the standard app. For a second world alongside it, open **Meanwhile Origins.app** from `build`. The separate executable `meanwhile-origins` defaults to `~/.meanwhile-origins` for its journal, lock, inbox and socket. An explicit `MEANWHILE_HOME` takes precedence. Leave that variable unset to keep the default directories separate. Neither app changes agent settings on launch. **Connections** edits the same provider settings as the original app if you choose to apply a change.

To build the isolated version, follow the [toolchain setup](#build-from-source) through the test step, then run

```sh
mkdir -p build
blood build --release -o build/meanwhile-origins
MEANWHILE_VARIANT=origins blood run meanwhile.bundle.main
codesign --force --sign - "build/Meanwhile Origins.app"
open "build/Meanwhile Origins.app"
```

### Inspect a frame

```sh
build/meanwhile --postcard build/harbour.png
build/meanwhile --preview build/planet.png
build/meanwhile --preview-create build/create.png
build/meanwhile --preview-origins build/origins.png --theme Blood
build/meanwhile --preview-origins build/meanwhile.png --theme Meanwhile
build/meanwhile --preview-origins-small build/origins-small.png
build/meanwhile --preview-ages build/ages.png
build/meanwhile --preview-mixed build/mixed.png
build/meanwhile --preview-mixed-small build/mixed-small.png
build/meanwhile --preview-research build/research.png
build/meanwhile --preview-rare build/rare.png
build/meanwhile --preview-society build/society.png
build/meanwhile --preview-land build/land.png
build/meanwhile --preview-trade build/trade.png
build/meanwhile --preview-minerals-small build/minerals-small.png
build/meanwhile --preview-ideas-small build/ideas-small.png
build/meanwhile --preview-modern build/modern.png
build/meanwhile --preview-press build/press.png
build/meanwhile --preview-records build/records.png
build/meanwhile --preview-demo build/agents.png
build/meanwhile --preview-compact build/compact.png
build/meanwhile --preview-hidden build/quiet.png
build/meanwhile --preview-zoom build/zoom.png
build/meanwhile --preview-night build/night.png
build/meanwhile --preview-borders build/atlas.png
build/meanwhile --preview-harbour build/greyhaven.png
build/meanwhile --preview-chronicle build/chronicle.png
build/meanwhile --preview-economy build/economy.png
build/meanwhile --preview-power build/power.png
build/meanwhile --preview-power-small build/power-small.png
build/meanwhile --preview-leaders build/leaders.png
build/meanwhile --preview-companies build/companies.png
build/meanwhile --preview-outage build/outage.png
build/meanwhile --preview-projects build/projects.png
build/meanwhile --preview-projects-small build/projects-small.png
build/meanwhile --preview-weather build/weather.png
build/meanwhile --preview-hurricanes build/hurricanes.png
build/meanwhile --preview-fronts build/fronts.png
build/meanwhile --preview-recovery build/recovery.png
```

Preview commands accept `--theme Blood` or `--theme Meanwhile` after the output path. They default to Blood and leave your saved choice alone. The postcard contains the harbour alone. The previews use Blood's native offscreen renderer at the window size for each view. The hurricane sheet captures the first six hurricanes at the same age, zoom and local solar time in a fresh simulation. The second sheet catches thunderstorms during lightning flashes. None of these commands install hooks.

## Performance and simulation checks

Run these against a release build. These commands use fresh worlds.

```sh
build/meanwhile --simulate 100
build/meanwhile --benchmark
build/meanwhile --study-ages
build/meanwhile --study-worlds 0 100
build/meanwhile --study-projects
build/meanwhile --study-checkpoints
build/meanwhile --verify-performance
```

The first command advances a fresh Orra by 1 to 1,000 years. It reports the most valuable firms, sector diversity, major outages, recoveries, political events and weather damage. It checks the population equation every month. At least every decade it reconciles trade, national totals, contracts, financial records and company payrolls and checks that each diplomatic relationship is unique. The age study follows one project from 10,000 BCE until 300 years after the first mechanisation, checks population accounting and compares the restored world to the continuous run. The world study takes a starting seed and a count up to 100. It follows each world for 300 years after mechanisation and prints one CSV row per seed using the [survey columns](docs/origins-seeds.csv). The benchmark uses a temporary directory and a native 1,180 × 830 offscreen window. It measures frame time, worker computation, atomic saving, weather texture preparation and the time to adopt a completed census. The project study runs 24 projects across three centuries, checks for duplicate missions and compares every activity report after a save and replay. [See benchmark results and limitations](docs/performance.md).

## Inside the project

All application and packaging code is Blood. The only direct packages are Blood's `ui`, `image`, `noise` and `objc`. The first-party UI package supplies its native platform host. The standard library handles JSON, filesystem operations, IPC, clocks, hashing and tests.

| Files | Responsibility |
| --- | --- |
| `world.blood`, `terrain.blood` | Spherical terrain, borders, place names and population |
| `orbit.blood`, `relief.blood`, `traffic.blood` | Projection, terrain detail, lighting, picking, labels, flights and agent links |
| `observatory.blood`, `latitude.blood` | World overview, population chart, navigation and agent activity |
| `atlas.blood` | Globe input, directory and inspection panel |
| `ages.blood`, `prehistory.blood`, `discoveries.blood` | Calendar changes, settlement, regional knowledge and its spread |
| `peoples.blood`, `age_study.blood` | Age comparisons, local research and simulation studies |
| `civilisation.blood`, `economy.blood`, `politics.blood` | Monthly simulation, census and annual government decisions |
| `civic.blood`, `diplomacy.blood` | Leaders, public pressure, treaties, armed forces and campaigns |
| `industry.blood`, `enterprise.blood` | Company strategy, investment, valuation, jobs, lobbying and branches |
| `supply.blood` | Service tenders, production, disruption, reserves and recovery |
| `power_panel.blood`, `power_map.blood`, `bulletin.blood` | Rankings, profiles, political map activity and headlines |
| `history.blood`, `journal_pages.blood`, `chronicle.blood` | Background worker, journal, historical replay and newspaper |
| `atmosphere.blood`, `hazards.blood` | Climate, disasters, damage and repairs |
| `clouds.blood`, `weather_art.blood` | Procedural clouds, storm motion and surface effects |
| `weather_panel.blood`, `weather_study.blood` | Tracking controls, forecasts and comparison images |
| `genesis.blood`, `legacy.blood` | World creation, cultural details and project relationships |
| `press.blood`, `checkpoint.blood` | Briefings, houses, records, recovery and compressed archives |
| `menubar.blood`, `inbox.blood` | Native Mac status button, window visibility and offline delivery |
| `benchmark.blood` | Performance and century checks |
| `fleet.blood`, `identity.blood` | Conversation state, project names, turn tickets and reef progress |
| `missions.blood`, `mission_study.blood` | Mission selection, effects, annual spending and replay checks |
| `projects.blood` | Project directory, activity reports and map |
| `hooks.blood`, `settings.blood` | Local event transport and reversible configuration |
| `paint.blood`, `coast.blood`, `harbour.blood` | Procedural scenery, light, water and ship animation |
| `desktop.blood`, `main.blood` | Window, controls, demo, persistence and CLI |
| `bundle.blood` | Mac application bundle and icon |

[Contributing and release guide](CONTRIBUTING.md) covers the pinned compiler, native window checks, platform support and the protected signing workflow. Live provider sessions and resource use over an entire workday still need testing.

## Licence

[MIT](LICENSE) © 2026 Meanwhile contributors.

## Website

The [Astro landing page](site/README.md) uses the native globe, the [Meanwhile mark](brand/meanwhile.svg) and app previews. From `site/` run `npm ci` and `npm run dev` with Node 22.23.4 or later. Node is only needed for the website.
