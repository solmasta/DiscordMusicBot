# WoW Forever - Rotation Macro

Builds one normal game macro (`WFRotation`) from a preset. No hidden buttons or
secure code: the macro is plain `/castsequence` and `/cast` lines.

Install: copy this folder to `Interface/AddOns/WoWForever`.

- Click the **minimap button** (drag to move; right-click picks up the macro) or type
  `/forever` to open the window.
- The window shows your class's rotations (tick "All classes" for the rest), the exact
  macro text with a 255-character meter, and whether the macro is active.
- Double-click a rotation (or click **Apply to macro**), then **Pick up macro** and drop it
  on an action bar slot - or click **Set key**, press a key, and it's bound in every form.

Slash commands: `/forever list`, `/forever <number or name>`, `/forever macro`,
`/forever show`, `/forever bind <key>`, `/forever try <spell>`, `/forever minimap`.

Feral Cat UPTIME: a short Rake, Claw, Claw, Rip loop (Rip at 3 combo) that keeps both bleeds
up far more often than the long 5-combo loop when Energy is the limit.

Feral Cat ONE BUTTON (preset 1): no modifier keys, front or rear. Rake, 4 Claws, Rip at
5 combo, 5 Claws, Ferocious Bite (one Rip per loop so it never clips; Shifting Power and
Faerie Fire fill any wait for Energy). Counts casts (a miss can leave you at 4); resets on combat end
or target change.

Feral Cat FRONT+REAR (preset 2): one macro for either position. Plain press = Shred
from behind, Claw from the front (the game falls through automatically). Hold Shift for
Rake, Alt for Rip, Ctrl for Ferocious Bite, so you spend combo points when you choose.

Bear tank (preset 3): plain press = Maul then Lacerate; Shift = Swipe, Ctrl = Growl,
Alt = Demoralizing Roar. Enrage and Frenzied Regeneration are left for you to press.

Bear tank ONE BUTTON (preset 4): plain press alternates Lacerate and Swipe (Maul added);
it can't count enemies, so use preset 3 if you want to choose Swipe yourself.

Fast response (`/forever fast`, or the checkbox): a held key never repeats a macro in WoW, so tap
the key. This turns on cast-on-key-down and a 400 ms spell queue so taps register as early as
possible. Applying any rotation (cat or bear) turns it on automatically; `/forever fast off` (or untick
the box) restores your previous settings and keeps it off.

Bleed timers: a small movable box shows how long YOUR debuffs for the active preset
(cat: Rake, Rip, Faerie Fire; bear: Lacerate, Demoralizing Roar) have left on the target (green > 5s, yellow <= 5s, red <= 2s, DOWN when missing). Toggle
in the window or with `/forever bleeds`. Display only; the macro can't act on it.

Bear tank MAX THREAT: Maul every swing plus Lacerate x5 then Swipe x2.

The macros never shapeshift for you. Druid forms swap your main action bar, so use a key bind
or a bar that doesn't change with forms.

Only presets built from Forever's published ability lists are included (currently Feral
Druid cat). More classes get added once their Forever ability list is verified. Macros are
limited to 255 characters. The macro refreshes from your last preset at login unless you
edited it yourself.
