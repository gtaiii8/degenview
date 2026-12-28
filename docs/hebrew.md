# Hebrew interface (experimental)

## Language file location

The Hebrew translation catalog lives at:

`assets/locales/he.po`

This is a **source-tree file**, not a plug-in or a file loaded from the installed application's folder. DegenView compiles it into the executable through `include_str!` in `src/i18n/locale.rs`. Do not copy it beside `degenview.exe`, into the installation directory, or into the user-data folder: an existing released binary cannot load this file on its own.

## Build this branch

From a terminal:

```bash
git clone https://github.com/gtaiii8/degenview.git
cd degenview
git switch feature/hebrew-rtl
cargo build --release --locked
```

The first build needs network access to fetch the exact egui source revision pinned in `Cargo.toml` and `Cargo.lock`. Keep `--locked`; do not run `cargo update` while using this experimental RTL branch.

The resulting executable is at `target/release/degenview` (or `target/release/degenview.exe` on Windows).

## Enable Hebrew in DegenView

1. Start the build made from `feature/hebrew-rtl`.
2. Open **Settings → Appearance → Language**.
3. Select **עברית**.
4. Restart DegenView when prompted.

The choice is saved and remains active after restarting. For a one-run test, set `DEGENVIEW_LOCALE=he` before launching the app; the saved setting remains unchanged.

## Translation coverage

The catalog contains all **6,732** source messages, so the language is registered without missing gettext keys. At this revision, **553 messages** contain Hebrew translations. Other entries deliberately retain their English source text and will appear in English. This is a partial first pass, not a complete Hebrew localization; wording, terminology and screens still need review.

The current glossary uses Israeli Hebrew and familiar trading terminology. Common product terms such as Pine, Pine Script, API, ticker symbols, exchange names, EMA, RSI, MACD, Long, Short, Stop Loss and Take Profit remain in their customary form where that is clearer to traders.

## RTL implementation and limitations

The app applies the selected BCP 47 language tag to egui with `Context::set_locale`. The pinned egui revision provides bidirectional text shaping, cursor/selection handling and right-to-left widget layout.

That revision comes from the still-unmerged upstream [egui PR #8836](https://github.com/emilk/egui/pull/8836), pinned to commit `c7a39e3e38ee234b33430a40800876ecf7c133af`. It is experimental and may need to be rebased or replaced when an equivalent upstream release is available. Do not treat this branch as a stable release.

The branch has not yet been visually verified on every operating system and every screen. In particular, review mixed Hebrew/English and numeric text, chart controls, side panels, dialogs, Pine Studio, keyboard navigation, text selection and IME input on Windows, macOS and Linux before distributing a build.
