# Forever Rotations

One-button rotation macros for **Feral Druids (cat and bear) in WoW: Forever**. On any other
class the addon stays quiet: no minimap button, no timers, no chat messages.

The addon writes one normal game macro, `WFRotation`, from the rotation you pick. There are
no hidden buttons and no protected code: the macro is plain `/castsequence` and `/cast`
lines that the game runs itself. Every rotation uses only abilities listed in Forever's
published Feral Druid guides.

## Install

Copy the `ForeverRotations` folder to `World of Warcraft/<your Forever folder>/Interface/AddOns/`
and restart the game (or `/reload`).

## Use

1. Click the minimap button or type `/forever` to open the window.
2. Pick a rotation. Double-click it, or click **Apply to macro**.
3. Either click **Set key** and press a key or mouse button, or click **Pick up macro** and
   drop it on an action bar slot.

Shapeshift into Cat or Bear Form yourself: the macros never change form. Druid forms swap
your main action bar, so a key bind (or a bar that does not change with forms) is the most
reliable way to press it.

## Rotations

| # | Rotation | What a press does |
|---|---|---|
| 1 | **Feral Cat UPTIME** (default) | Loops Rake, Claw, Claw, Rip (Rip at 3 combo points). Short loop, so Rake and Rip stay up as much as possible. |
| 2 | **Feral Cat ONE BUTTON** | Loops Rake, 4 Claw, Rip, 5 Claw, Ferocious Bite (spenders at 5 combo points, one Rip per loop). |
| 3 | **Feral Cat FRONT+REAR** | Shred from behind, Claw from the front. Shift = Rake, Alt = Rip, Ctrl = Ferocious Bite. |
| 4 | **Bear Tank** | Maul + Lacerate. Shift = Swipe, Ctrl = Growl, Alt = Demoralizing Roar. |
| 5 | **Bear Tank ONE BUTTON** | Maul, then alternates Lacerate and Swipe (single target + AoE). Ctrl = Growl, Alt = Demoralizing Roar. |
| 6 | **Bear Tank MAX THREAT** | Maul, then Lacerate x5 and Swipe x2. Ctrl = Growl, Alt = Demoralizing Roar. |

The cat rotations also target the nearest enemy, keep auto-attack on and use both trinkets
in combat. When the next cat step cannot be cast yet (usually low Energy), rotations 1 and 2
fall through to Shifting Power, then Faerie Fire.

`/castsequence` only moves on when a cast succeeds, so the cat loops wait for Energy by
themselves. A macro cannot read combo points, so the loops count casts: a dodged or missed
Claw can leave you one point short. Loops restart when combat ends or you change target.

## Bleed timers

A small movable box shows how long **your** debuffs for the active rotation have left on the
target (cat: Rake, Rip, Faerie Fire; bear: Lacerate, Demoralizing Roar). Green above 5
seconds, yellow at 5 or less, red at 2 or less, DOWN when missing. Display only. Toggle it in
the window or with `/forever bleeds`.

## Fast response (optional, off by default)

A held key never repeats a macro in WoW, so you tap the key. The **Fast response** checkbox
(or `/forever fast`) turns on two normal game options so taps register as early as possible:
cast on key down, and a 400 ms spell queue. This changes those options for all your action
buttons. While it is on, the addon re-applies both options at every login and zone change, so
changing them by hand won't stick; turn fast response off first. `/forever fast off` restores
your previous settings.

## Slash commands

`/forever` (or `/wf`) opens the window. Also: `list`, `<number or name>`, `macro`, `show`,
`bind <key>`, `try <spell>`, `minimap`, `bleeds [on|off]`, `fast [off]`, `help`.

## Notes

- English game clients only for now: the macros use English spell names.
- Macros are limited to 255 characters; every rotation fits.
- At login the macro is refreshed from your last rotation, unless you edited it yourself.
