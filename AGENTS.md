# Repository Guidelines

## Project Structure & Module Organization
- `init.fnl` bootstraps Lazy and loads Fennel modules via `safe-setup`; keep startup logic here lean.
- Source Fennel lives in `fnl/`: place shared settings under `fnl/core/` and plugin-specific logic under `fnl/plugins/`.
- Tangerine writes compiled Lua to `tan/`; never edit these outputs manually—regenerate instead.
- `plugin/0-tangerine.lua` handles Tangerine bootstrap and runtimepath wiring; adjust only when changing compilation strategy.
- `lazy-lock.json` pins plugin revisions; update after dependency changes and commit the diff.

## Build, Compile & Local Checks
- Install or refresh plugins with `NVIM_APPNAME=tanvim nvim --headless "+Lazy sync" "+qa"`; rerun until the command exits cleanly.
- Save any `fnl/` file to trigger Tangerine’s `onsave` hook; for a full rebuild run `NVIM_APPNAME=tanvim nvim --headless "+FnlCompile!" "+qa"` (forces every module to recompile).
- Validate the environment using `NVIM_APPNAME=tanvim nvim --headless "+checkhealth" "+qa"` before opening a pull request.

## Coding Style & Naming Conventions
- Write Fennel with two-space indentation and prefer expressive, dashed keywords over camelCase.
- Match module names to their paths (`fnl/core/options.fnl` exposes `core.options`); keep filenames lowercase and hyphen-free.
- When Lua helpers are unavoidable, format them with `stylua` and mirror Neovim’s style (2 spaces, trailing commas avoided).

## Testing Guidelines
- Automated tests are not yet configured; exercise new flows in a fresh Neovim session (`nvim -u ~/.config/tanvim/init.fnl --clean`).
- Document manual verification steps in the PR and keep repro files alongside the feature under `fnl/plugins/`.
- Scan `:messages` after startup to confirm every module loads without Tangerine or runtime errors.

## Commit & Pull Request Guidelines
- With no existing history, adopt Conventional Commit prefixes (`feat:`, `fix:`, `docs:`) and keep commits focused on one change.
- Include regenerated build artifacts (`tan/*.lua`) and lockfile updates in the same commit as the source change.
- Pull requests should describe the user impact, list manual checks (commands above), and attach screenshots or clips for UI tweaks.
