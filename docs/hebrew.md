# Hebrew interface (experimental)

## Separate Windows installation

The Hebrew build is designed to run beside the original DegenView without sharing its database or drawings.

- Original installation: remains in its existing installation folder.
- Hebrew program: installs under `%LOCALAPPDATA%\Programs\DegenView Hebrew`.
- Original user data: `%APPDATA%\es.nico.degenview`.
- Hebrew user data: `%APPDATA%\DegenView Hebrew\Data`.
- Hebrew cache: `%LOCALAPPDATA%\DegenView Hebrew\Cache`.

The Hebrew launcher sets `DEGENVIEW_DATA_DIR` and `DEGENVIEW_CACHE_DIR` before starting the app. The same paths are forwarded when the app relaunches after an update. The Hebrew build also has a different application ID, a separate Windows installer identity and separate secure-storage service names for API keys and broker credentials. It therefore does not overwrite the original app's data or saved credentials.

The Hebrew launcher's Windows notifications are disabled so that notification activation cannot be routed to the original installation. This does not disable notifications in the original DegenView.

The Hebrew build's default MCP server port is **8766**; the original keeps **8765**. If you copy the original database into the Hebrew data folder and both instances have MCP enabled, check the Hebrew instance under **Settings → MCP Server** and set its port to 8766 before enabling both servers. A copied database can retain the old saved port, overriding the new default.

**Use the Hebrew installer or the `Run-DegenView-Hebrew.bat` launcher. Do not install the Hebrew build over the original DegenView directory.** The Hebrew installer has its own uninstaller entry and Start menu shortcut.

## Language file location

The Hebrew translation catalog lives at:

`assets/locales/he.po`

This is a **source-tree file**, not a plug-in or a file loaded from the installed application's folder. DegenView compiles it into the executable through `include_str!` in `src/i18n/locale.rs`. Do not copy it beside `degenview.exe` or into the user-data folder: an existing released binary cannot load this file on its own.

## Build this branch

From a terminal:

```bash
git clone https://github.com/gtaiii8/degenview.git
cd degenview
git switch feature/hebrew-rtl
cargo build --release --locked
```

The first build needs network access to fetch the exact egui source revision pinned in `Cargo.toml` and `Cargo.lock`. Keep `--locked`; do not run `cargo update` while using this experimental RTL branch.

The resulting executable is at `target/release/degenview.exe` on Windows. Place it in a separate folder with the root-level `Run-DegenView-Hebrew.bat`, then start it through that BAT file. On Windows, the app's self-update check looks only at releases of this fork, not at the original DegenView repository.

## Enable Hebrew in DegenView

1. Start the Hebrew build from its Start menu shortcut or `Run-DegenView-Hebrew.bat`.
2. Open **Settings → Appearance → Language**.
3. Select **עברית**.
4. Restart DegenView when prompted.

The choice is saved and remains active after restarting.

## Keeping your existing drawings

The Hebrew instance starts with its own empty data folder; it does not read, change or delete the original drawings.

To make a separate copy of your existing workspace, first close **both** DegenView applications. Copy the entire contents of:

`%APPDATA%\es.nico.degenview`

into:

`%APPDATA%\DegenView Hebrew\Data`

Then start the Hebrew build. This creates an independent snapshot of the database, drawings, scripts and settings. After the copy, changes made in one installation do not appear in the other. Do not point both applications at the same folder.

API keys and broker credentials are deliberately stored under different secure-storage names; enter them again in the Hebrew instance. The original credentials are left untouched.

## Translation coverage

The catalog contains all **6,732** source messages. At this revision, **553 messages** contain Hebrew translations. Other entries deliberately retain their English source text and will appear in English. This is a partial first pass, not a complete Hebrew localization; wording, terminology and screens still need review.

The current glossary uses Israeli Hebrew and familiar trading terminology. Common product terms such as Pine, Pine Script, API, ticker symbols, exchange names, EMA, RSI, MACD, Long, Short, Stop Loss and Take Profit remain in their customary form where that is clearer to traders.

## RTL implementation and limitations

The app applies the selected BCP 47 language tag to egui with `Context::set_locale`. The pinned egui revision provides bidirectional text shaping, cursor/selection handling and right-to-left widget layout.

That revision comes from the still-unmerged upstream [egui PR #8836](https://github.com/emilk/egui/pull/8836), pinned to commit `c7a39e3e38ee234b33430a40800876ecf7c133af`. It is experimental and may need to be rebased or replaced when an equivalent upstream release is available. Do not treat this branch as a stable release.

The branch has not yet been visually verified on every operating system and every screen. In particular, review mixed Hebrew/English and numeric text, chart controls, side panels, dialogs, Pine Studio, keyboard navigation, text selection and IME input on Windows, macOS and Linux before distributing a build.
