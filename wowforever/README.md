# WoW Forever - Sequence Builder

GSE-style sequences. Install: copy this folder to `Interface/AddOns/WoWForever`.

Open the editor with `/forever ui`. Each press of a macro containing
`/click WoWForeverRotation` (use the Pick up macro button) advances the sequence one step.

A sequence has:

- `step:` sequential (loop), priority (1,1,2,1,2,3...), reverse (1,2,1,3,2,1...), random
- `pre:` runs once at the start of a sequence
- `keypress:` / `keyrelease:` run on every press, before / after the step
- `post:` runs each time a loop completes (not for random)
- `reset:` `combat`, `target`, or `combat/target` - when the sequence restarts
- `steps:` one step per line. Bare spell names mean `/cast`; use `;;` to put
  several commands in one step, e.g. `/cast Shred ;; /cast Claw`

Example:
```
name: Feral
step: sequential
reset: combat/target
pre: /cast Cat Form
keypress:
keyrelease:
post:
steps:
Rake
Shred
Shred
Rip
```

Presets for your class load from the window; save your own with Save & Apply
(import/export is copy/paste of that text). Slash commands: `/forever` for help.
Changes made in combat apply when combat ends.

## HUD and finish prompt

`/forever hud` toggles a movable readout of target health %, estimated time to
die, combo points and Energy. When the target is at or below 20% health (change
with `/forever finish <percent>`) it shows FINISH: hold **Alt** while pressing the
macro to cast Ferocious Bite first. `/forever vars` prints the watched values.
Macros can't read health themselves, so the Alt key is how you act on the prompt.

`/forever refresh` (or the Refresh button) re-syncs the macro and sequence without a `/reload`.
The addon also re-syncs automatically after every fight and on zoning.
`/forever sound on|off` toggles the alert played when FINISH lights up.
