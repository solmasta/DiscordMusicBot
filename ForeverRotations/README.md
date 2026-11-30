# Forever Rotations

One-button rotation macros for **Druids (Feral cat, Feral bear, Balance) and Combat and Assassination Rogues in WoW:
Forever**. On any other class the addon stays quiet: no minimap button, no timers, no chat messages.

The addon writes one normal game macro, `WFRotation`, from the rotation you pick. There are
no hidden buttons and no protected code: the macro is plain `/castsequence` and `/cast`
lines that the game runs itself. Every rotation uses only abilities listed in the Forever class
guides on Wowhead.

## Install

Copy the `ForeverRotations` folder to `World of Warcraft/<your Forever folder>/Interface/AddOns/`
and restart the game (or `/reload`).

## Use

1. Click the minimap button or type `/forever` to open the window.
2. Click a rotation. It goes onto your `WFRotation` macro straight away; the list marks it
   **ACTIVE**.
3. Click **Pick up macro** and drop it on an action bar slot.

Shapeshift into Cat or Bear Form yourself: the macros never change form. Druid forms swap
your main action bar, so put the macro on a bar that does not change with forms.

## Rotations

Every rotation is **one button with no modifier keys**: just press it. Each spec has a
**Single Target** rotation and, where its Forever kit has an AoE ability, an **AoE** rotation.
Every rotation uses only abilities from the Forever class guides.

| Spec | Single Target | AoE |
|---|---|---|
| **Feral Cat** | Rake, Claw, Claw, Rip (Rip at 3 combo points) | **Multi-Target:** Rake, then switch to the next enemy (spreads Rake over a pack) |
| **Bear Tank** | Primal Bite whenever ready, Lacerate | Primal Bite whenever ready, then Lacerate + 3 Swipes |
| **Balance** | Wrath, Insect Swarm, Moonfire, Starfire x2, Wrath, Starfire x2 | Hurricane at your mouse pointer (5+ enemies or trash) |
| **Combat Rogue** | Shank on cooldown; Sinister Strike x2, Slice and Dice, Sinister Strike x2, Eviscerate | Blade Flurry on cooldown + the single-target loop |
| **Assassination Rogue** | Shank on cooldown; Mutilate x2, Slice and Dice, Mutilate x2, Eviscerate | none: the guide says Assassination has no AoE |

How they were chosen:

- **Feral Cat:** the loop with the best Rake and Rip uptime in a simulation of six loops (assumed
  Rake 9s, Rip 12s, 10 to 20 energy per second). Claw works from the front or the back.
- **Feral Cat Multi-Target:** not from the guide (Cat Form has no AoE ability in Forever; Swipe is a
  Bear ability). Each press Rakes your target and then switches to the next enemy, so a pack ends up
  with Rake on every mob. It moves your target on every press, even when you lack Energy, and it
  spends no combo points.
- **Bear Tank:** the tank guide's priorities. **Maul is not in either bear macro**: the guide says to
  Maul only with spare Rage (over 35 single target, over 50 AoE) so it never costs you Primal Bite,
  and a macro cannot read Rage. Press Maul yourself when Rage is high.
- **Balance:** the Balance guide's cycle; both DoTs are refreshed every 8 casts. A missed Wrath
  (no Eclipse charges) cannot be seen by a macro. The AoE rotation needs a client that supports
  casting at the cursor, and it will not re-cast while Hurricane is already channelling.
- **Rogues:** Slice and Dice uptime comes first in both guides, so the loops were picked by
  simulation (assumed Slice and Dice 9s +3s per extra combo point; Mutilate +2 points). Slice and Dice
  stays up about 48 / 73 / 94% (Combat) and 58 / 85 / 95% (Assassination) of the time at 10 / 15 /
  20 energy per second, while still spending points on Eviscerate.

A macro cannot read combo points, Rage, buff timers or how many enemies are nearby, so the loops
count casts and restart when combat ends or you change target.

Not in any macro (press them yourself): Maul, Barkskin, Frenzied Regeneration, Growl, Challenging Roar,
Demoralizing Roar, Faerie Fire, Kick, Kidney Shot, Gouge, Vanish, Garrote, Cold Blood, Adrenaline Rush,
trinkets, potions and Thistle Tea. The macros never change your form.

## Bleed timers

A small movable box shows how long **your** debuffs for the active rotation have left on the
target (cat: Rake, Rip; bear: Lacerate, Demoralizing Roar). Green above 5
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
`try <spell>`, `minimap`, `bleeds [on|off]`, `fast [off]`, `help`.

## Notes

- English game clients only for now: the macros use English spell names.
- Macros are limited to 255 characters; every rotation fits.
- At login the macro is refreshed from your last rotation, unless you edited it yourself.
