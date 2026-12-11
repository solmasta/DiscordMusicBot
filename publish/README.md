# Publishing Forever Rotations on CurseForge

Everything needed for the CurseForge upload. Nothing in this folder goes into the addon itself.

| File | What it is |
|---|---|
| `build.sh` | Builds the upload zip: `publish/dist/ForeverRotations-<version>.zip` (game files only) |
| `description.md` | The project page text (paste into the project's Description, Markdown mode) |
| `logo/logo-512.png` | The project logo (512x512 PNG); `logo/logo.svg` is its source |
| `changelog.md` | Release notes for this version (paste into the file's Changelog, Markdown mode) |

## Each release

1. Set `## Version:` in `ForeverRotations/ForeverRotations.toc`.
2. Run the checks: `python3 tools/wowtest/run.py` and `python3 tools/sim/simulate.py --strict`.
3. Run `publish/build.sh`.
4. On the project page: **Upload File**. Pick the zip and set:
   - **Game version:** WoW Forever (the `## Interface: 16001` build).
   - **Release type:** Release (Beta or Alpha for test builds).
   - **Display name:** `Forever Rotations <version>`.
   - **Changelog:** the top section of `changelog.md`, in Markdown.
5. Write the new version's notes at the top of `changelog.md` for next time.

## First time only: create the project

On curseforge.com, signed in: **Create a Project**, then:

- **Game:** World of Warcraft. **Class:** Addons.
- **Name:** Forever Rotations. **Summary:** One-button Single Target and AoE rotations for every DPS and tank spec in WoW: Forever.
- **Main category:** Combat. Other categories: Class, Action Bars.
- **License:** your choice. CurseForge lists them. All Rights Reserved keeps every right; MIT lets others reuse the code.
- **Description:** `description.md`.
- **Logo:** `publish/logo/logo-512.png` (512x512; `logo.svg` is the source, so it can be rendered at any size).
- **Screenshots:** a few in-game shots help a lot: the window with a rotation selected, the debuff timer box, the minimap button.

The project is reviewed by CurseForge moderation before it becomes public, which usually takes a few days.

## Optional: automatic uploads later

Once the project exists, its **Project ID** is shown on the project page. Adding
`## X-Curse-Project-ID: <id>` to the .toc and a CurseForge API token lets a packager (the BigWigs
packager in a GitHub Action) upload each tagged release by itself. That works best with the addon in
a repository of its own, with the ForeverRotations folder contents at the root.
