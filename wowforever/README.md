# WoW Forever – Rotation Macro addon

Install: copy this `wowforever` folder to `Interface/AddOns/WoWForever`
(folder name must match the `.toc`). Adjust the `## Interface:` number in the
`.toc` if your client version differs.

Usage:
```
/forever set Corruption, Agony, Unstable Affliction, Shadow Bolt
/forever mode priority     # first castable spell each press (default)
/forever mode sequence     # one spell per press, in order
/forever show              # prints the generated macro
```
Presets: `/forever ui` opens a picker for your class; or `/forever presets` then
`/forever preset 1` (or by name, e.g. `/forever preset frost mage`). Presets are
starting points defined in `Presets.lua`; edit them freely.

A floating button appears on screen (shift-drag to move, right-click to open the window). Or make a macro containing `/click WoWForeverRotation` and put it on
your action bar, or paste the printed macro text directly.
Conditionals work: `/forever add [@focus,harm] Polymorph`.

Note: the game only allows a macro to cast one spell per keypress and
prevents addons from automating decisions, so this is a priority/sequence
macro builder, not a full rotation bot.
