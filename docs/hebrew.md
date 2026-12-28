# Hebrew interface

## Where the language file belongs

The catalog is stored in the source tree at:

`assets/locales/he.po`

Do **not** copy it next to the installed EXE or into the user-data folder. DegenView compiles this file into the application through `include_str!` in `src/i18n/locale.rs`.

## How to enable Hebrew

1. Build or install a build created from the `feature/hebrew-rtl` branch of this repository.
2. Open **Settings → Appearance → Language**.
3. Select **עברית**.
4. Restart DegenView when prompted.

The Hebrew choice is stored by DegenView and remains selected after restarting.

## Translation status

This is an experimental first pass. The catalog includes every source message so the language can be selected safely, and common navigation, settings, chart and trading labels are translated. Messages not translated yet deliberately keep their English source text. The catalog needs a full terminology and visual review before being considered complete.

## RTL implementation

The UI direction and bidirectional text are provided by an exact, temporary egui revision pinned in `Cargo.toml` and `Cargo.lock`. It comes from upstream PR #8836. Replace the Git pin with a released crates.io version when that implementation is published. Verify mixed Hebrew/English strings, chart controls, dialogs, text fields, Pine Studio and keyboard navigation on Windows, macOS and Linux.
