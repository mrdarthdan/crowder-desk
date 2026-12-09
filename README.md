# Crowder Desk

A small desktop widget for Windows and Kubuntu (KDE Plasma). It shows eight cards at a glance:

- **Weather:** current conditions, today's high and low, wind, humidity, sunset time, and the next three days (Open-Meteo, no API key needed).
- **Blog Plan:** your next unchecked tasks with due dates. These come from the Blog Plan program in Benchwright; tick a box and it's marked done there too. **Open** goes to the program in Benchwright.
- **Today's recipe:** one recipe from Crowder Kitchen each day, with your favorites picked more often. "View recipe" opens the whole recipe in its own window. The shuffle button picks another. A recipe shown in the last 14 days isn't picked again unless nothing else fits your section filter.
- **Light:** golden and blue hour for the next morning and evening, a color outlook for the next sunrise or sunset (from the high, mid and low cloud forecast), the moon's phase, rise and set, the next full or new moon, and the best night for stars in the coming week.
- **Shoot Planner:** the best-scoring sunrise, sunset, blue hour or night session at your saved spots over the next day and a half, with its time window, the main reason for the score and any heat, wind or NWS alert; the next three runners-up; and your next planned outing with its packing progress. Scores use the same rules as the Shoot Planner (`src/shootsky.js` is a copy of the planner's `sky.js`). Needs the same sign-in as the Blog Plan card. **Open** goes to the planner.
- **Quick note:** type a line and press Enter to add it to today's Obsidian daily note (using your Daily Notes folder and date format) or to an inbox note. Notes can be added as timestamped bullets, tasks or plain bullets.
- **Job search:** your open, starred, new and applied counts from the Job Tracker, starred reqs you haven't applied to (with a warning when the 1-month rule will drop them), and follow-ups that are due. Clicking a title opens the posting, and the **Applied** button marks it in the tracker. **Followed up** hides a follow-up for 7 days; it comes back sooner if the req moves to a new stage (callback or interview).
- **Picket Station:** one story from the latest briefing. Arrows step through the rest; buttons open the sources or the full briefing.

It is a real Tauri app (the same stack as CrowderSphere), not a browser tab. It has no title bar, sits on the desktop behind your other windows, stays out of the taskbar, and lives in the system tray.

## Using it

- **Reorder cards:** hover over a card and drag the dotted handle at its top edge, or use the arrows under Settings → Widget → Cards.
- **Move:** drag the top bar. **Resize:** drag any edge. Position and size are remembered.
- **Ctrl+Alt+Space** (anywhere) brings the widget up, even after Win+D, with the cursor in Quick note. In "On desktop" placement it sits on top until you click away, then goes back behind your windows.
- **Offline:** each card keeps its last good data. If a refresh fails (no network at startup, a service down), the card shows that data dimmed with "Couldn't refresh · showing data from …", and refreshes as soon as the network is back.
- **Updates:** Crowder Desk checks GitHub for a new version shortly after it starts and every 6 hours. When there is one, a banner offers **Install and restart**. Settings → About has **Check for updates**.
- **Tray icon:** left-click shows or hides the widget. Right-click gives Refresh, Settings and Quit.
- **The – button** (or Alt+F4) hides the widget to the tray. It keeps running.
- **Settings** (gear icon):
  - Location search and °F/°C
  - Blog Plan sign-in. It uses the same email and password as Benchwright and Crowder Kitchen. Only a sign-in token is stored (in Windows Credential Manager), never the password.
  - Which recipe sections to pick from, and whether to favor favorites
  - News desk: All, Defense, Space or Tech
  - Placement: On desktop (behind windows), Normal, or Always on top
  - Background opacity, which cards to show, and whether to start with Windows
- **Refresh:** automatic. Weather every 15 minutes, tasks every 10, shoot scores and news every 30, and everything at midnight. F5 or the refresh button forces it.

Note: Win+D ("show desktop") hides any window, including this widget. Press Ctrl+Alt+Space or click the tray icon to bring it back.

**Secrets:** the sign-in token and the Job Tracker key are kept in Windows Credential Manager (as `com.crowder.desk` entries), not in the widget's settings. Versions before 1.3 kept them in the widget's local storage; 1.3 moves them on first start.

## On Kubuntu

Each release has two Linux downloads:

- **`Crowder.Desk_<version>_amd64.AppImage`** (recommended): updates itself like the Windows app. Save it to `~/Applications`, then `chmod +x` it (or Properties → Permissions → Is executable) and run it. Turn on "Start Crowder Desk when I sign in" in Settings so it comes back after a reboot.
- **`Crowder.Desk_<version>_amd64.deb`**: installs system-wide with `sudo apt install ./Crowder.Desk_<version>_amd64.deb` and shows up in the app launcher. Update it by installing the next .deb.

Differences from Windows:

- **Secrets** go in KDE Wallet (through the Secret Service) instead of Credential Manager. The first time, KDE may ask you to open or create a wallet.
- **Obsidian vault** defaults to `~/Documents/Obsidian/Dan Crowder`; change it under Settings if your vault is elsewhere.
- **Wayland:** Plasma's Wayland session doesn't let apps keep themselves behind other windows, remember their position, or grab a global shortcut, so Crowder Desk runs under XWayland to keep all three. For **Ctrl+Alt+Space** to work while another app has focus, set System Settings → Security & Privacy → Legacy X11 App Support → "As above, plus any key typed while the Control, Alt, or Meta keys are pressed". Set `CROWDER_DESK_WAYLAND=1` to run it as a native Wayland app instead.
- **Tray icon:** clicking it opens its menu (Show / hide, Refresh, Settings, Quit); Linux trays don't pass a plain left-click through.
- Peek at Desktop (Meta+D) hides the widget like Win+D does; Ctrl+Alt+Space brings it back.

## Building

You need Node.js and Rust (`rustup`). You already have both from CrowderSphere.

```powershell
npm install
npm run dev      # run it in development
npm run build    # make the installers
```

The installers are written to `src-tauri\target\release\bundle\nsis\` (a setup `.exe`) and `...\bundle\msi\`.

On Kubuntu, install the build libraries once (`sudo apt install libwebkit2gtk-4.1-dev libayatana-appindicator3-dev librsvg2-dev libssl-dev libdbus-1-dev libxdo-dev patchelf build-essential`), then `npm run build -- --bundles deb,appimage`; the packages land in `src-tauri/target/release/bundle/deb/` and `.../appimage/`.

### Or let GitHub build it

Under **Actions → Build desktop installers → Run workflow**, start a build and download the installers from the run's artifacts (`crowder-desk-windows` and `crowder-desk-linux`).

### Releasing a version

The in-app updater reads `latest.json` from the newest GitHub release, so the repo must be public and releases must be signed.

One-time setup: in the repo's **Settings → Secrets and variables → Actions**, add
- `TAURI_SIGNING_PRIVATE_KEY`: the contents of `%USERPROFILE%.tauricrowder-desk.key`
- `TAURI_SIGNING_PRIVATE_KEY_PASSWORD`: leave empty (the key has no password)

Keep that key file safe. Without it, installed copies can't verify any future update. Its public half is in `tauri.conf.json` under `plugins.updater`.

Each release:

```powershell
npm run set-version 1.3.0   # updates package.json, tauri.conf.json, Cargo.toml, Cargo.lock
git commit -am "Crowder Desk 1.3.0"
git tag v1.3.0
git push origin main v1.3.0
```

The tag build checks that the version matches the tag, then publishes the release with the installers, their signatures and `latest.json`.

To build signed update files locally, set `$env:TAURI_SIGNING_PRIVATE_KEY = Get-Content -Raw $env:USERPROFILE.tauricrowder-desk.key` before `npm run build`.

## Where the data comes from

| Card | Source | Access |
|---|---|---|
| Weather | `api.open-meteo.com` | public |
| Blog Plan | Supabase `public.wb_tasks` (Benchwright's Blog Plan program) | needs a Benchwright member sign-in (RLS) |
| Recipe | Supabase `plico.recipes`, `plico.sections`, `plico.favorites` | public read; favorites need sign-in |
| News | Supabase `public.news_briefings` (latest `briefing_date`) | public |
| Light | `api.open-meteo.com` hourly cloud layers + sun/moon math in `src/sky.js` | public |
| Shoot Planner | Supabase `public.shoot_spots`, `public.shoot_outings`; `api.open-meteo.com`; `api.weather.gov` alerts | needs a Shoot Planner member sign-in (RLS) |
| Job search | Job Tracker Apps Script web app (`action=list` / `action=update`) | web app URL + KEY, set in Settings |
| Quick note | Files in your Obsidian vault, written by the Rust side (`append_note`) | local; writes only inside the vault |

The Supabase URL and publishable key are set in `src/api.js`. The publishable key is meant to ship in apps; row-level security still decides what it can read.

## Project layout

```
src/                 widget front end (plain HTML/CSS/JS, no bundler)
  index.html app.js  the widget
  recipe.html/js/css the recipe window
  api.js             settings, Supabase auth + REST, Open-Meteo
  shoot.js           Shoot Planner card data and scoring
  shootsky.js        copy of the Shoot Planner's sky.js (keep the two identical)
  icons.js           weather and UI icons
src-tauri/           Rust shell: window, tray, autostart, window-state, single-instance,
                     Ctrl+Alt+Space, Credential Manager secrets, updater
scripts/set-version.mjs  sets (or checks) the version in all four files
app-icon.png         1024px source icon (regenerate all sizes with `npm run icons`)
```
