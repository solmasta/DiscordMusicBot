# Forever Rotations

One-button rotation macros for **Druids (Feral cat, Feral bear, Balance) and Combat and Assassination Rogues in WoW:
Forever**. On any other class the addon stays quiet: no minimap button, no timers, no chat messages.

The addon writes one normal game macro, `WFRotation`, from the rotation you pick. There are
no hidden buttons and no protected code: the macro is plain `/castsequence` and `/cast`
lines that the game runs itself. Every rotation uses only abilities listed in Forever's
published Feral Druid guides.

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

## Modifier keys (the same on every rotation)

| Key | Cat | Bear |
|---|---|---|
| plain press | runs the rotation | runs the rotation |
| **Shift** | Rake | Swipe |
| **Alt** | Rip | Demoralizing Roar |
| **Ctrl** | Ferocious Bite | Growl |

Holding a key does that one move instead of the rotation for that press. **Balance** has no
bite or taunt, so its keys are: Shift = Insect Swarm, Alt = Moonfire, Ctrl = Starfire. **Combat Rogue**
keys: Shift = Blade Flurry, Alt = Slice and Dice, Ctrl = Eviscerate. **Assassination Rogue** keys: Shift =
Cold Blood, Alt = Slice and Dice, Ctrl = Eviscerate (Shift + Ctrl together = Cold Blood, then Eviscerate).

## Rotations

Three profiles: **Uptime** keeps bleeds and debuffs rolling, **Threat** is highest threat,
**High Damage** is most damage per press.

| Rotation | What a press does |
|---|---|
| **Feral Cat - All-in-One** | No keys at all: Rake, Claw, Claw, Rip. Best bleed uptime in the simulation. |
| **Feral Cat - Uptime** (default) | Loops Rake, Claw, Claw, Rip (Rip at 3 combo points). Short loop, so Rake and Rip stay up as much as possible. |
| **Feral Cat - High Damage** | Loops Rake, 4 Claw, Rip, 5 Claw, Ferocious Bite (spends at 5 combo points, one Rip per loop). |
| **Feral Cat - Front + Rear** | Shred from behind, Claw from the front; you spend combo points with the keys above. |
| **Bear Tank - All-in-One** | No keys at all: Primal Bite whenever ready, then Lacerate, Lacerate, Swipe on repeat. No Maul (see below). |
| **Bear Tank - Uptime** | The guide's single-target priority: Primal Bite, Maul, Lacerate every press. |
| **Bear Tank - AoE** | The guide's AoE priority: Primal Bite, Maul, then Lacerate and 3 Swipes on repeat. |
| **Bear Tank - Threat** | Primal Bite, Maul, then Lacerate x4 and Swipe. |
| **Bear Tank - High Damage** | Primal Bite, Maul, Swipe every press; Lacerate only when Swipe can't be cast. |
| **Bear Tank - One Button** | Primal Bite, Maul, then alternates Lacerate and Swipe (single target + AoE). |

**Bear priorities** follow the Forever Feral Druid Tank guide: Primal Bite whenever it is
available, keep Lacerate stacked, and use Maul only to dump spare Rage (over 35). A macro cannot
read Rage, so the rotations that include Maul spend Rage on it every press. When Rage is low
(off-tanking, light hitters) that can leave too little for Primal Bite, so use **All-in-One**,
which has no Maul. The guide's Maul thresholds are over 35 Rage on one target and over 50 in
AoE; the macro cannot check either. Not in any macro: Barkskin, Frenzied Regeneration, Challenging Roar and the
Enrage opener (press those yourself).

The **All-in-One** rotations have no modifier lines at all, so Shift, Alt and Ctrl do nothing
special: you just press. (The cat one is simulation-optimised; the bear one is a reasoned choice,
because there is no rage or Lacerate data to simulate.)

**Balance** (from the Forever Balance guide): the loop pulls with Wrath, applies Insect Swarm and
Moonfire, then does Starfire x2, Wrath, Starfire x2, so both DoTs are refreshed every 8 casts and
each Wrath banks Eclipse charges for the Starfires after it. A missed Wrath banks nothing and a macro
cannot see it, so a miss shifts the cycle (it restarts on combat end or a new target).

| Rotation | What a press does |
|---|---|
| **Balance - All-in-One** | No keys: Wrath, Insect Swarm, Moonfire, Starfire x2, Wrath, Starfire x2, repeat. |
| **Balance - Uptime** | Same loop, plus the Shift / Alt / Ctrl keys above. |
| **Balance - AoE** | Hurricane at your mouse pointer (5+ enemies, or trash that dies before DoTs finish). Won't re-cast while channelling. |
| **Balance - Mana Saver** | Insect Swarm, then Wrath only. The guide's answer to running low on mana (Moonfire is your most expensive spell). |

**Balance AoE:** with 5 or more enemies the guide says to channel Hurricane; the AoE rotation does that
at your cursor, so keep the pointer over the pack (`[@cursor]` placement needs a client that supports
it). For up to four enemies the guide spreads Insect Swarm then Moonfire onto each target and attacks
one main target. A macro cannot count enemies or track which target has your DoTs, so do that by
hand: Tab to a target, hold Shift (Insect Swarm), then Alt (Moonfire), and run **Balance - Uptime** on
your main target.

There is no Threat or High Damage Balance rotation: the guide gives one damage cycle and a mana
saver, and casters do not tank. Shift into Moonkin Form yourself.

**Combat Rogue** (from the Forever Combat Rogue guide): keep Slice and Dice up, build with Sinister
Strike, dump spare points into Eviscerate, Shank on cooldown. A macro cannot read combo points or buff
timers, so the loops count casts. The guide's priority is Slice and Dice uptime, so I simulated
loops (assumed SnD 9s +3s per extra combo point, 10/15/20 energy per second): the Uptime loop
(Sinister Strike x3, Slice and Dice) keeps it up 87 / 96 / 97% of the time, the All-in-One loop
(Sinister Strike x2, Slice and Dice, Sinister Strike x2, Eviscerate) 48 / 73 / 94% while also
spending points on Eviscerate. The timer box shows your own Slice and Dice buff.

| Rotation | What a press does |
|---|---|
| **Combat - All-in-One** | No keys: Shank on cooldown, then Sinister Strike x2, Slice and Dice, Sinister Strike x2, Eviscerate. |
| **Combat - Uptime** | Sinister Strike x3, Slice and Dice for maximum Slice and Dice uptime; spend with the Ctrl key. Shank on cooldown. |
| **Combat - High Damage** | The All-in-One loop plus Adrenaline Rush as soon as it is ready in combat. |

Not in any macro (press them yourself): Kick, Kidney Shot, Gouge, Vanish, Garrote, Cold Blood (the
guide uses it on your first 5-point Eviscerate), Blade Flurry as an opener, potions and Thistle Tea.
The macros use Sinister Strike (standard Combat); Backstab needs you behind the target. To fit the
255-character limit the longer Rogue macros leave out the targeting and Shank lines.

**Assassination Rogue** (from the Forever Assassination guide): build with Mutilate, keep Slice and Dice
up, Eviscerate at 4+ combo points, Shank on cooldown, Cold Blood on a full 5-point Eviscerate. Loops
were simulated the same way (assumed Mutilate +2 points, SnD 9s +3s per extra point, 10/15/20 energy
per second).

| Rotation | What a press does |
|---|---|
| **Assassination - All-in-One** | No keys: Shank on cooldown, then Mutilate x2, Slice and Dice, Mutilate x2, Eviscerate. Slice and Dice up 58 / 85 / 95% of the time. |
| **Assassination - Uptime** | Mutilate x2, Slice and Dice: Slice and Dice up 95 / 97 / 97%. Spend with the Ctrl key (Shift + Ctrl = Cold Blood + Eviscerate). Shank on cooldown. |

There is no separate Assassination High Damage rotation: an Eviscerate-heavy loop spends points faster but
drops Slice and Dice uptime to 30 / 45 / 53%, and the guide ranks Slice and Dice uptime first. Not in any
macro: Vanish + Garrote opener, Kick, Kidney Shot, Gouge, potions and Thistle Tea.

There is no cat Threat rotation: cats want less threat, not more.

The cat rotations also target the nearest enemy and keep auto-attack on. They only attack:
trinkets, Shifting Power and Faerie Fire are left out for now, so nothing in them can take you
out of Cat Form except the cat abilities themselves.

`/castsequence` only moves on when a cast succeeds, so the cat loops wait for Energy by
themselves. A macro cannot read combo points, so the loops count casts: a dodged or missed
Claw can leave you one point short. Loops restart when combat ends or you change target.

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
