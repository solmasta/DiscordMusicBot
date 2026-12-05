-- Forever Rotations: builds ONE normal game macro from a preset and
-- puts it on your cursor. No hidden buttons, no secure code - the macro
-- is plain /castsequence + /cast lines, so nothing here can get out of sync.

local _, WF = ...
local MACRO_NAME = "WFRotation"
local MAX = 255 -- the game cuts macros at 255 characters

-- Version from the .toc file, so it is only ever written in one place.
local function getVersion()
    local fn = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    local ok, v = pcall(fn, "ForeverRotations", "Version")
    return (ok and v) or "?"
end
WF.version = getVersion()

local function say(msg) print("|cff33ccffForever Rotations|r: " .. msg) end

-- The macro line that presses a rotation button. With "cast on key down" on (the game default,
-- and what Fast response sets), /click must send a key-DOWN click ("LeftButton 1"): a plain
-- "/click Button" is a key-up click, which the button ignores in that mode, so the macro did
-- nothing at all (4.46: pressing the bear macro on action slot 1 neither targeted nor cast).
function WF.clickLine(buttonName)
    local ok, down = pcall(GetCVarBool, "ActionButtonUseKeyDown")
    if ok and down then return "/click " .. buttonName .. " LeftButton 1" end
    return "/click " .. buttonName
end

-- Register game events safely: an event this client does not have (4.45: LEARNED_SPELL_IN_TAB)
-- must never raise an error, because an error while the addon loads stops the rest of the file
-- (that is what hid the minimap button and broke the rotations). Returns the frame.
function WF.listen(frame, ...)
    for i = 1, select("#", ...) do
        pcall(frame.RegisterEvent, frame, (select(i, ...)))
    end
    return frame
end

-- Presets: each is a list of macro lines. castsequence advances only when the
-- cast succeeds, so it waits for Energy by itself.
-- ONE BUTTON, NO MODIFIER KEYS: every spec has a Single Target rotation and, where its Forever
-- kit has an AoE ability, an AoE rotation. Just press the key; Shift / Alt / Ctrl do nothing.
-- Every rotation uses only abilities from the Forever class guides. A macro cannot read combo
-- points, Rage, buff timers or how many enemies are near, so loops count casts and restart
-- when combat ends or you change target. Macros are capped at 255 characters.
-- No AoE rotation for Assassination (the guide: no AoE; play Combat for cleave). Feral Cat has
-- no AoE ability in Forever (Swipe is a Bear ability), so its pack rotation spreads Rake instead.
local PRESETS = {
    ------------------------------------------------------------------ FERAL CAT
    -- From the Forever Feral DPS guide: keep Rake up, keep a 5 combo point Rip up, fill with Shred
    -- from behind (Claw when you can't). Loop: Rake, builder, builder, Rake, builder, Rip: two Rakes
    -- per loop keep the bleed up and give combo points, so Rip lands on 5. castsequence only moves on
    -- when a spell casts, so it waits for Energy by itself. Faerie Fire (Feral) is the Cat/Bear
    -- version only, so it cannot knock you out of Cat Form. Ferocious Bite is left to you.
    -- 4.42: also a GSE-style step sequence (gse field below): every press targets and does the
    -- Prowl / Ravage / Pounce opener line, then runs the next of three steps. Each step has both
    -- loops plus one extra (Shifting Power, Faerie Fire, Shifting Power), so each press stays under
    -- 255 characters while the whole sequence holds more (Pounce fits again). With the GSE-style
    -- engine off, the plain one-macro "lines" version is used.
    -- SINGLE TARGET (4.56, 4.57). Front or behind, one plain macro:
    --   Ravage from Prowl when behind; from the front the opener is Rake (the Shred loop's first).
    --   Two loops side by side: the Shred loop only casts when you are behind (Shred needs it);
    --   when it cannot, the press falls through to the Claw loop. Each ends in Rip at 5 combo
    --   points. [learned:Shred] keeps the Shred loop out until Shred is learned.
    --   Prowl comes AFTER the attacks: it is only cast when nothing else could (you are not in
    --   melee range yet), so a press in range opens straight away and a press on the way in puts
    --   you in Prowl. Prowl is off the global cooldown, so with Prowl first (4.41-4.55) a press in
    --   range went into Prowl and Raked in the same press. "!" never toggles Prowl off.
    --   "/cast [nocombat] !Prowl; Shifting Power": Prowl out of combat, Shifting Power in combat
    --   (the guide: when no Energy is wasted, so after the builders). Before 4.56 Shifting Power
    --   fired in Prowl on the way in, which took you out of Prowl.
    --   4.57: Faerie Fire (Feral) back as the last line, [combat] only (it would pull from 30 yards
    --   and break Prowl on the way in). Pounce (4.56) made room for it. No /startattack (it would
    --   break Prowl; Rake, Claw and Shred start auto attack themselves).
    --   4.59: the Claw loop is Rake, Claw, Rake, Claw, Rake, Rip (was Claw, Claw, Rake, Claw,
    --   Claw, Rip). Rake is the better builder for its Energy (35 Energy: a hit, a 9 s bleed and a
    --   combo point; Claw 40 Energy: a hit and a combo point), so Rake every other cast keeps the
    --   bleed up. Simulator: about 6% more damage while levelling, slightly more at 60.
    --   4.63: Faerie Fire is the filler, the last line, [combat] only (never pulls from 30 yards or
    --   breaks Prowl): cast whenever the attacks cannot (waiting for Energy), at most every 6 s (its
    --   cooldown on Forever). "Faerie Fire (Feral)()|Faerie Fire": the Feral one once learned, else
    --   the normal one, which works in every form on Forever. Not an item of the loops (4.62): a
    --   castsequence stops on a spell that is on cooldown, so the loop would wait up to 6 s.
    --   4.67: Faerie Fire is an item of the Claw loop again, never a /cast line before other lines.
    --   In 4.65 the game did only Attack and Faerie Fire (you; your form did not change). Its 6 s
    --   cooldown is a Forever change the game client does not know: during the cooldown the client
    --   still sends the cast, the server refuses it, and nothing after that line runs on that press
    --   ("another action is in progress"). Shifting Power (a Forever spell) behaves the same, which
    --   is why Faerie Fire as the last line after it (4.63) was never cast. Inside the loop it is
    --   reached about every 20 s, long after its cooldown, so it never blocks; it lasts 40 s.
    --   RULE: Faerie Fire / Shifting Power only inside a loop or on the last line (tools/wowtest).
    --   4.68 (you: take the reset out): the loops restart at Rake when combat ends (reset=combat),
    --   not on every target change. With no reset at all the loops kept their place from mob to
    --   mob: a loop waiting at Rip on a new mob (no combo points) or at Shred from the front never
    --   moved again (test: 3 of 4 solo fights stuck). reset=combat: one mob at a time never sticks;
    --   if the next mob is on you before combat ends it can stick on that mob until combat ends.
    --   4.65: moved up to the line after Ravage (you: "no Faerie Fire every 6 s"): as the last line
    --   it only came when every attack and Shifting Power failed, so in a fight it was rare. Now it
    --   goes out whenever its 6 s cooldown is ready; its 1 s global cooldown costs little, Energy
    --   keeps coming meanwhile.
    --   Prowl switches the main action bar to the Prowl bar: the addon copies its macros from the
    --   Cat bar to the same button there (WF.mirrorProwlBar), so the button keeps working.
    -- 4.70 (YOUR macro, chosen from the simulator comparison, with Shifting Power on the last line):
    --   /targetenemy [noharm][dead] (you: "targetenemy is how I like"): picks the nearest enemy
    --   when you have none or yours died, never changes a live target.
    --   [noform] Cat Form was here (4.70-4.72); removed in 4.73 at your request. Shift back yourself.
    --   4.74 (you: "/startattack after target"): /startattack is line 2, right after the target.
    --   From 8-25 yards it switches auto attack on but no swing lands, so you are not in combat
    --   and the "[nocombat] Feral Charge" on the last line still goes off.
    -- 4.75 (you: "its not resetting after a kill"): the game handles a target change as an event
    --   AFTER the macro has run, so on the press that picked the next mob the loop still cast its
    --   old step (Claw, Faerie Fire) on it, and only then reset (simulated with the game's event
    --   order, SIM_EVENT_RESET=1: Rake first on 116 of 330 new mobs). Now the press that targets
    --   does nothing else: the casts need a live enemy ([harm,nodead]) and /targetenemy and
    --   /startattack come after them. With no target or a dead one the press only targets, the
    --   reset lands before the next press, and that press Rakes (Rake first on 330 of 330). It
    --   costs one key press per mob, not a global cooldown. Same for the AoE macro.
    --   One loop: Rake, Faerie Fire, Claw x3, Ferocious Bite (4 combo points); it restarts on a
    --   new target and when combat ends, so it can never stick on a mob. "Ferocious Bite|Rip":
    --   Rip until Ferocious Bite is learned, so the combo points are always spent. Faerie Fire
    --   comes once per loop, never before its 6 s cooldown is over (4.67 rule). Shifting Power on
    --   the last line (its Forever cooldown blocks every line after it). No Prowl, Ravage or Shred.
    --   Simulator, normal Faerie Fire, 5 min: 41% idle, 72 damage/s (4.69: 40%, 75; your macro
    --   without Shifting Power: 67%, 59).
    -- 4.71 (you: "mimic this", your ZappaMacroEngine sequence: step 1 Feral Charge, steps 2-4 the
    --   loop, with auto target): the addon's step button does not work on the Forever client
    --   (4.47), so the steps are one macro. Feral Charge is the opener, [nocombat] only: from 8-25
    --   yards the first press charges in; in melee range the game skips it (too close) and the
    --   press goes on to the loop. Not in combat, so it can never hold up the loop while it cools
    --   down (Zappa tries it every 4th press; here a refused Feral Charge would spend every press).
    --   It comes before /startattack, which can count as being in combat and skip it.
    -- 4.72 (you: "cat st is not targeting" after 4.71; the targeting line is unchanged since 4.55):
    --   Feral Charge on a line before the attacks can spend the press when the server refuses it
    --   (too close, cooling down), like Faerie Fire in 4.65, so nothing after it ran. It is now on
    --   the last cast line, "[nocombat] Feral Charge; Shifting Power": out of range Rake fails in
    --   the game client and the press reaches the charge; in range Rake casts first. /startattack
    --   is the very last line (it is no cast, and starting auto attack can count as combat, which
    --   would skip the charge).
    { name = "Druid - Feral Cat ANYWHERE", group = "cat", profile = "Single Target",
      title = "Feral Cat - Single Target", desc = "Feral Charge in, then Rake, Faerie Fire, Claw x3, Ferocious Bite; Shifting Power for Energy.",
      howto = "Cat Form, one target, any position. It targets the nearest enemy when you have none (or yours died). From 8-25 yards the first press Feral Charges in (out of combat only); after a kill one press picks the next enemy and the next press Rakes it; then keep pressing: Rake, Faerie Fire (the Feral one once you have it, else the normal one), three Claws, Ferocious Bite (Rip until you learn Ferocious Bite), and round again; Shifting Power in combat while you wait for Energy. The loop starts again at Rake on a new target and when combat ends. No Prowl opener: Prowl and Ravage yourself if you want one.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Rake", track = { "Rake", "Rip", "Faerie Fire (Feral)", "Faerie Fire" }, lines = {
        "/castsequence [harm,nodead] reset=target/combat Rake, Faerie Fire (Feral)()|Faerie Fire, Claw, Claw, Claw, Ferocious Bite|Rip",
        "/cast [harm,nodead,nocombat] Feral Charge; [harm,nodead] Shifting Power",
        "/targetenemy [noharm][dead]",
        "/startattack",
    } },
    -- AOE (4.56; not from the guide: Cat Form has no AoE ability in Forever, Swipe is Bear only).
    -- YOU press Tab to move to the next enemy; the first press on each new target Rakes it
    -- (reset=target), so every mob bleeds. Staying on one target, it Claws to 5 points and Rips.
    -- It never changes target by itself: the 4.40-4.55 version tabbed on every press, also when
    -- Rake could not cast (no Energy), so it raced through the targets. 4.65: Faerie Fire every 6 s,
    -- right after targeting, as in Single Target.
    { name = "Druid - Feral Cat MULTI (Rake spread)", group = "cat", profile = "AoE",
      title = "Feral Cat - AoE", desc = "Rakes each new target you Tab to, then Claw and Rip, Faerie Fire. Never changes target itself.",
      howto = "Cat Form, 2+ enemies. Press Tab to move to the next enemy; the first press on each new target Rakes it, so every mob bleeds. Stay on one target and it Claws to 5 combo points and Rips, with Faerie Fire after the second Claw (the Feral one once you have it, else the normal one). Shifting Power while you wait for Energy. It never changes your target by itself (it only picks one when you have none or yours died; that press only targets, so the next one Rakes the new mob).",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Rake", track = { "Rake", "Rip", "Faerie Fire (Feral)", "Faerie Fire" }, lines = {
        "/castsequence [harm,nodead] reset=target Rake, Claw, Claw, Faerie Fire (Feral)()|Faerie Fire, Claw, Claw, Rip",
        "/cast [harm,nodead,combat] Shifting Power",
        "/targetenemy [noharm][dead]",
    } },
    ------------------------------------------------------------------ BEAR TANK
    -- 4.40 rebuild (priority list, tuned for threat at levels 20-39 and still right at 60): Maul on
    -- every swing is a levelling bear's best single-target threat (off the global cooldown), so it
    -- now runs in Single Target and Max Threat; Swipe takes spare Rage. In the simulator this is
    -- about 20% more threat than the 4.39 loop, at level 30 and at 60. AoE is unchanged (Swipe-led,
    -- still the best AoE at 20-39). Older notes below describe earlier versions.
    -- From the Forever Feral tank guide. Every press:
    --   Enrage before the pull (out of combat only) for starting Rage, as the guide's opener says.
    --   Primal Bite whenever it is ready (top priority).
    --   Demoralizing Roar once per target, Faerie Fire every 6 s (its cooldown on Forever): the
    --   guide says to keep both debuffs up.
    -- 4.64: "reset=30" / "reset=40" never worked in game: the timer starts again every time the
    --   macro is pressed, so a key pressed steadily never reaches it and the step stayed on "null"
    --   (Faerie Fire once, then never again). Faerie Fire is now a plain /cast (its 6 s cooldown
    --   spaces it), Demoralizing Roar resets on a new target or after combat. The same fix went
    --   into every rotation that used "reset=<seconds>": once per fight, or counted inside a loop.
    --   Lacerate otherwise: stacks to 5 and keeps the stack from dropping.
    -- Faerie Fire: only the Bear/Cat version, written "Faerie Fire (Feral)()" (the trailing () is
    -- how Classic macros spell a name with brackets; without it "(Feral)" is read as a rank). If
    -- this character does not have Faerie Fire (Feral) the addon drops the line, so the caster
    -- Faerie Fire is never cast in a form. (4.24-4.33 used plain "Faerie Fire", which in Bear Form
    -- broke the Single Target rotation while the AoE one, without Faerie Fire, kept working.)
    -- Maul is left out here (the guide: only with spare Rage, never at the cost of Primal Bite; a
    -- macro cannot read Rage). The Max Threat rotation adds it for heavy-hitting pulls.
    -- 4.39 (your layout, same shape as the cat macro): Primal Bite on cooldown, Faerie Fire (Feral)
    -- every 40 s, then one loop: Demoralizing Roar, then Lacerate, Swipe, Maul three times. The loop
    -- only moves on when a spell casts, so it waits for Rage by itself; spells you have not learned
    -- are taken out of the loop (at a low level: Demoralizing Roar, Swipe, Maul, Swipe, Maul...).
    -- 4.65: Maul only until Lacerate is learned (you: reduce idle time). Maul is off the global
    --   cooldown and took the Rage first (it is queued whenever the press hits the global
    --   cooldown), so Lacerate and Swipe seldom cast: simulator 45% busy, 60 dps, 104 threat/s;
    --   without Maul 70% busy, 72 dps, 130 threat/s. Before Lacerate, Maul still beats Swipe.
    -- 4.38: Maul is queued on every swing until you learn Primal Bite (levelling bears have little
    -- else, and nothing to save Rage for); once Primal Bite is learned the line is removed, as the
    -- guide says (Max Threat keeps Maul). Enrage before the pull is left out of this one to fit
    -- the 255-character limit (Max Threat and AoE still have it).
    -- 4.37: Lacerate is now pressed inside a sequence (Lacerate, Swipe), the same way the
    -- AoE rotation does it, which works in game where the plain "/cast Lacerate" line did not.
    -- The macro icon is Bear Form: an action-bar icon for these macros is fixed, it never shows
    -- which spell is being cast (the old Lacerate icon looked "stuck").
    -- Swipe after Lacerate (4.35): if Lacerate cannot be cast (at 5 stacks, if Forever does not
    -- allow refreshing a full stack; not enough Rage; not learned yet) the press falls through to
    -- Swipe instead of doing nothing. Before the 4.35 fix the Single Target rotation stopped once
    -- Lacerate was at 5 stacks while AoE (Lacerate + Swipe) kept going. When Lacerate can be cast it
    -- uses the global cooldown and Swipe is skipped, so nothing changes. Maul until Swipe is learned.
    { name = "Druid - Bear Tank ALL-IN-ONE (no mods)", group = "bear", profile = "Single Target",
      title = "Bear Tank - Single Target", desc = "Primal Bite, Lacerate, Swipe, Demoralizing Roar, Faerie Fire; Maul until you learn Lacerate.",
      howto = "Bear Form, tanking one target. Press steadily: Enrage before the pull, Primal Bite when ready, Demoralizing Roar on each new target, Lacerate, Swipe and Faerie Fire in turn (the Feral one once you have it, else the normal one), Swipe with spare Rage, and Maul on every swing until you learn Lacerate. Spells you have not learned are skipped (at 20-39: mostly Maul, Swipe and Demoralizing Roar). Barkskin and Frenzied Regeneration when damage spikes. The bar icon is a fixed picture.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Bear Form", track = { "Lacerate", "Demoralizing Roar", "Faerie Fire (Feral)", "Faerie Fire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [nocombat] Enrage",
        "/startattack",
        "/cast Primal Bite",
        "/castsequence reset=combat/target Demoralizing Roar, null",
        "/castsequence reset=combat/target Lacerate, Swipe, Faerie Fire (Feral)()|Faerie Fire",
        "/cast [unlearned:Lacerate] Maul",
        "/cast Swipe",
    } },
    -- AoE: Enrage before the pull, Primal Bite on cooldown, Demoralizing Roar (hits the whole pack)
    -- every 30 s, then Lacerate on your target and three Swipes for pack threat. No Maul.
    { name = "Druid - Bear Tank AOE", group = "bear", profile = "AoE",
      title = "Bear Tank - AoE", desc = "Primal Bite, Demoralizing Roar, Lacerate + 3 Swipes, twice.",
      howto = "Bear Form, tanking a pack. Enrage before the pull, Primal Bite when ready, Demoralizing Roar on the whole pack, then Lacerate and three Swipes twice, then Demoralizing Roar again (about every 15-20 seconds). Growl or Challenging Roar yourself when a mob runs at someone else.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Swipe", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [nocombat] Enrage",
        "/startattack",
        "/cast Primal Bite",
        "/castsequence reset=combat/target Demoralizing Roar, Lacerate, Swipe, Swipe, Swipe, Lacerate, Swipe, Swipe, Swipe",
        "/cast [unlearned:Swipe] Maul",
    } },
    ------------------------------------------------------------------ BALANCE
    -- Balance guide: pull with Wrath, apply Insect Swarm and Moonfire, then one Wrath into two
    -- Starfire (a Wrath that lands banks Eclipse charges for both). Insect Swarm and Moonfire each
    -- have their own 12 s timer (assumed Classic duration) and are recast when due; otherwise
    -- Wrath, Starfire, Starfire. A missed Wrath cannot be seen by a macro.
    { name = "Druid - Balance ALL-IN-ONE (no mods)", group = "balance", profile = "Single Target",
      title = "Balance - Single Target", desc = "Insect Swarm and Moonfire kept up; Wrath, Starfire, Starfire.",
      howto = "Moonkin Form, one target. Press steadily (Wrath and Starfire have cast times). Keeps Insect Swarm and Moonfire up (recast every 12 seconds) and casts two Starfires after each Wrath. Low on mana? Cast Wrath on its own.",
      speed = "Tap steadily, about every 0.25 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Wrath", track = { "Insect Swarm", "Moonfire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/castsequence reset=target/12 Insect Swarm, null",
        "/castsequence reset=target/12 Moonfire, null",
        "/castsequence reset=combat/target Wrath, Starfire, Starfire",
    } },
    -- Balance guide AoE: with five or more enemies, or on trash, channel Hurricane. Cast at your
    -- MOUSE POINTER ([@cursor]); it will not re-cast while Hurricane is already channelling.
    -- (4.29) Wrath fills while Hurricane is on cooldown or not learned yet; [nochanneling] keeps it
    -- from cutting a Hurricane short.
    { name = "Druid - Balance AOE", group = "balance", profile = "AoE",
      title = "Balance - AoE", desc = "Hurricane at your cursor. 5+ enemies or trash.",
      howto = "5+ enemies or trash. Point your mouse at the pack and press: Hurricane lands there, and Wrath on your target while Hurricane is on cooldown. Pressing again while it channels does nothing, so it won't cancel itself.",
      speed = "Press once per Hurricane. Pressing again while it channels does nothing.",
      icon = "Hurricane", track = { "Insect Swarm", "Moonfire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [nochanneling:Hurricane,@cursor] Hurricane",
        "/cast [nochanneling] Wrath",
    } },
    ------------------------------------------------------------------ COMBAT ROGUE
    -- Combat guide: Slice and Dice up at all times, build with Sinister Strike, dump spare points
    -- into Eviscerate, Shank on cooldown. Loop chosen by simulation (assumed SnD 9s +3s per extra
    -- point): Slice and Dice up 48 / 73 / 94% at 10 / 15 / 20 energy/s while spending on Eviscerate.
    { name = "Rogue - Combat ALL-IN-ONE (no mods)", group = "rogue", profile = "Single Target",
      title = "Combat - Single Target", desc = "Shank on cooldown; Sinister Strike, SnD, Eviscerate.",
      howto = "One target. Press every time it is ready: Shank when ready, Sinister Strikes, Slice and Dice, Eviscerate. Kick, Cold Blood and Adrenaline Rush stay on their own keys.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Sinister Strike", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Shank",
        "/castsequence reset=combat/target Sinister Strike, Sinister Strike, Slice and Dice, Sinister Strike, Sinister Strike, Eviscerate",
    } },
    -- Combat guide AoE: no true AoE; Blade Flurry gives cleave, and you carry on the single-target
    -- rotation. Blade Flurry is used as soon as it is ready in combat (off the global cooldown).
    { name = "Rogue - Combat AOE", group = "rogue", profile = "AoE",
      title = "Combat - AoE", desc = "Blade Flurry on cooldown + the single-target loop.",
      howto = "2+ enemies standing together. Same as Single Target, plus Blade Flurry whenever it is ready so your hits also strike a second enemy.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Blade Flurry", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [combat] Blade Flurry",
        "/cast Shank",
        "/castsequence reset=combat/target Sinister Strike, Sinister Strike, Slice and Dice, Sinister Strike, Sinister Strike, Eviscerate",
    } },
    ------------------------------------------------------------------ ASSASSINATION ROGUE
    -- Assassination guide: build with Mutilate, Slice and Dice up at all times, Eviscerate at 4+
    -- points, Shank on cooldown. Loop chosen by simulation (assumed Mutilate +2 points): Slice and
    -- Dice up 58 / 85 / 95% at 10 / 15 / 20 energy/s while spending on Eviscerate. Cold Blood is not
    -- in the macro (the guide saves it for a full 5-point Eviscerate).
    { name = "Rogue - Assassination ALL-IN-ONE (no mods)", group = "assassination", profile = "Single Target",
      title = "Assassination - Single Target", desc = "Shank on cooldown; Mutilate, SnD, Eviscerate.",
      howto = "One target. Press every time it is ready: Shank when ready, Mutilate, Slice and Dice, Eviscerate. Press Cold Blood yourself before a 5-point Eviscerate.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Mutilate", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Shank",
        "/castsequence reset=combat/target Mutilate|Sinister Strike, Mutilate|Sinister Strike, Slice and Dice, Mutilate|Sinister Strike, Mutilate|Sinister Strike, Eviscerate",
    } },
    -- AoE (4.53, not from a guide: the Assassination guide has no AoE section; Classic basics, on
    -- request): the single-target loop on your target, and Fan of Knives (skipped if your client has
    -- no such spell or you have not learned it) with Energy the loop cannot use yet. First in the
    -- macro it took the Energy every 10 s and Eviscerate never cast (simulator, strict check).
    { name = "Rogue - Assassination AOE", group = "assassination", profile = "AoE",
      title = "Assassination - AoE", desc = "The single-target loop + Fan of Knives with spare Energy.",
      howto = "2+ enemies. Same as Single Target, plus Fan of Knives with Energy the loop cannot use yet (only if you have it; otherwise this is the single-target rotation). Not from the guide: it has no AoE section.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Mutilate", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Shank",
        "/castsequence reset=combat/target Mutilate|Sinister Strike, Mutilate|Sinister Strike, Slice and Dice, Mutilate|Sinister Strike, Mutilate|Sinister Strike, Eviscerate",
        "/cast Fan of Knives",
    } },
    ------------------------------------------------------------------ MARKSMANSHIP HUNTER
    -- From the Forever Marksmanship Hunter guide: a priority rotation. Keep Hunter's Mark and
    -- Serpent Sting up, then Arcane Shot, Aimed Shot, Sniper Shot (when talented); Rapid Fire
    -- whenever it is ready. Hunter's Mark is cast once per target and again every 2 minutes
    -- ("/castsequence reset=target/120 ..., null").
    -- Serpent Sting is re-cast about every 15 seconds, or on a new target (reset=target/15).
    -- The shots are plain /cast lines in priority order: the first one off cooldown fires.
    -- Every Hunter rotation first sends your pet at the target (/petattack), then Hunter's Mark,
    -- recast every 2 minutes (its duration).
    -- Not in the macro: traps, Viper Sting, Tranquilizing Shot (the guide uses them only when a
    -- fight asks for it), and Trueshot Aura (keep it up yourself).
    { name = "Hunter - Marksmanship ST", group = "hunter", profile = "Single Target",
      title = "Marksmanship - Single Target", desc = "Mark, Serpent Sting, then Arcane / Aimed / Sniper Shot.",
      howto = "Ranged, one target. Sends your pet in, then Hunter's Mark (recast every 2 minutes), Serpent Sting every 15 seconds, Rapid Fire when ready, then the best shot off cooldown. Use traps, Viper Sting and Tranquilizing Shot yourself when needed.",
      speed = "Tap steadily, about every 0.25 to 0.5 seconds. Aimed Shot has a cast time; presses during it are ignored.",
      icon = "Aimed Shot", track = { "Hunter's Mark", "Serpent Sting" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence reset=target/120 Hunter's Mark, null",
        "/castsequence reset=target/15 Serpent Sting, null",
        "/cast Rapid Fire",
        "/cast Arcane Shot",
        "/cast Aimed Shot",
        "/cast Sniper Shot",
    } },
    -- AoE (guide AoE priority): Hunter's Mark on your target, Multi-Shot (best with 4 or fewer
    -- enemies), Volley for its full duration. A macro cannot count enemies, so each press casts
    -- Multi-Shot when it is ready and otherwise channels Volley at your MOUSE POINTER. Every line
    -- is guarded with [nochanneling] so a press never cuts a Volley short. Explosive Trap is left
    -- to you (the guide: run in for it only if mana allows and no other trap is needed).
    { name = "Hunter - Marksmanship AOE", group = "hunter", profile = "AoE",
      title = "Marksmanship - AoE", desc = "Multi-Shot when ready, else Volley at your cursor.",
      howto = "Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.",
      speed = "Tap steadily, about every 0.5 seconds. While Volley channels, presses do nothing, so it always runs its full duration.",
      icon = "Volley", track = { "Hunter's Mark" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence [nochanneling] reset=target/120 Hunter's Mark, null",
        "/cast [nochanneling] Rapid Fire",
        "/cast [nochanneling] Multi-Shot",
        "/cast [nochanneling,@cursor] Volley",
        "/cast [unlearned:Volley] Arcane Shot",
    } },
    ------------------------------------------------------------------ BEAST MASTERY HUNTER
    -- From the Forever Beast Mastery Hunter guide (priority): keep Hunter's Mark and Serpent Sting
    -- up, use Summon Hawk, cast Arcane Shot every third time instead of Summon Hawk, then Aimed
    -- Shot; Rapid Fire and Bestial Wrath whenever they are up. "Summon Hawk, Summon Hawk, Arcane
    -- Shot" is a /castsequence: it only moves on when the cast succeeds, so while Summon Hawk is on
    -- cooldown the press falls through to Aimed Shot. Hunter's Mark every 2 minutes; Serpent
    -- Sting about every 15 seconds or on a new target. Not in the macro: Intimidation (use it when
    -- there is something to stun), traps, Viper Sting, Tranquilizing Shot, Trueshot Aura.
    { name = "Hunter - Beast Mastery ST", group = "beastmastery", profile = "Single Target",
      title = "Beast Mastery - Single Target", desc = "Mark, Sting, Hawk x2 + Arcane Shot, Aimed Shot; cooldowns.",
      howto = "Ranged, one target. Sends your pet in, then Hunter's Mark (recast every 2 minutes), Serpent Sting every 15 seconds, Rapid Fire and Bestial Wrath when ready, Summon Hawk twice then Arcane Shot, Aimed Shot otherwise. Intimidation and traps stay on your own keys.",
      speed = "Tap steadily, about every 0.25 to 0.5 seconds. Aimed Shot has a cast time; presses during it are ignored.",
      icon = "Bestial Wrath", track = { "Hunter's Mark", "Serpent Sting" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence reset=target/120 Hunter's Mark, null",
        "/castsequence reset=target/15 Serpent Sting, null",
        "/cast Rapid Fire",
        "/cast Bestial Wrath",
        "/castsequence Summon Hawk, Summon Hawk, Arcane Shot",
        "/cast Aimed Shot",
    } },
    -- AoE (guide AoE priority, same as Marksmanship plus Bestial Wrath): Hunter's Mark on your
    -- target, Rapid Fire and Bestial Wrath when ready, Multi-Shot, otherwise Volley at your MOUSE
    -- POINTER for its full duration. Every line is guarded with [nochanneling] so a press never cuts
    -- a Volley short. Explosive Trap is left to you (only if mana allows).
    { name = "Hunter - Beast Mastery AOE", group = "beastmastery", profile = "AoE",
      title = "Beast Mastery - AoE", desc = "Cooldowns, Multi-Shot when ready, else Volley at your cursor.",
      howto = "Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire, Bestial Wrath and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.",
      speed = "Tap steadily, about every 0.5 seconds. While Volley channels, presses do nothing, so it always runs its full duration.",
      icon = "Volley", track = { "Hunter's Mark" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence [nochanneling] reset=target/120 Hunter's Mark, null",
        "/cast [nochanneling] Rapid Fire",
        "/cast [nochanneling] Bestial Wrath",
        "/cast [nochanneling] Multi-Shot",
        "/cast [nochanneling,@cursor] Volley",
    } },
    ------------------------------------------------------------------ SURVIVAL HUNTER (full melee)
    -- From the Forever Survival Hunter guide (full melee, priority): pet in, Hunter's Mark, keep
    -- Raptor Strike queued (it rides on your next swing, off the global cooldown), then Mongoose Bite,
    -- Immolation Trap, Strider Kick and Summon Hawk (when talented) as they come off cooldown;
    -- Rapid Fire whenever it is up. Not in the macro: the guide's "run out for Serpent Sting + Auto
    -- Shot while you have the Strider Kick buff" (it needs you to move), traps for control, Viper
    -- Sting, Tranquilizing Shot, Trueshot Aura.
    { name = "Hunter - Survival ST", group = "survival", profile = "Single Target",
      title = "Survival - Single Target", desc = "Full melee: Raptor Strike queued, Mongoose Bite, trap, Strider Kick.",
      howto = "Melee, one target. Sends your pet in, Hunter's Mark (recast every 2 minutes), keeps Raptor Strike queued, Rapid Fire when ready, then Mongoose Bite, Immolation Trap, Strider Kick and Summon Hawk. Run out for Serpent Sting yourself when the guide says.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Raptor Strike waits for your next swing, so extra presses are harmless.",
      icon = "Raptor Strike", track = { "Hunter's Mark", "Serpent Sting" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/startattack",
        "/castsequence reset=target/120 Hunter's Mark, null",
        "/cast Rapid Fire",
        "/cast Raptor Strike",
        "/cast Mongoose Bite",
        "/cast Immolation Trap",
        "/cast Strider Kick",
        "/cast Summon Hawk",
    } },
    -- AoE (guide AoE priority, same as the other Hunter specs): pet in, Hunter's Mark, Rapid Fire,
    -- Multi-Shot when ready, otherwise Volley at your MOUSE POINTER for its full duration; every line
    -- guarded so a press never cuts Volley short. Explosive Trap is left to you.
    { name = "Hunter - Survival AOE", group = "survival", profile = "AoE",
      title = "Survival - AoE", desc = "Multi-Shot when ready, else Volley at your cursor.",
      howto = "Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.",
      speed = "Tap steadily, about every 0.5 seconds. While Volley channels, presses do nothing, so it always runs its full duration.",
      icon = "Volley", track = { "Hunter's Mark" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence [nochanneling] reset=target/120 Hunter's Mark, null",
        "/cast [nochanneling] Rapid Fire",
        "/cast [nochanneling] Multi-Shot",
        "/cast [nochanneling,@cursor] Volley",
        "/cast [unlearned:Volley] Arcane Shot",
    } },
    ------------------------------------------------------------------ PROTECTION WARRIOR
    -- From the Forever Protection Warrior guide (priority). Defensive Stance; the macro never swaps
    -- stances. Each press: Shield Block (off the global cooldown) fires alongside the first of
    -- Revenge and Shield Slam that is usable (the talent you lack is skipped). When both are
    -- on cooldown: Thunder Clap and Demoralizing Shout every 30 s and Battle Shout every 2 min,
    -- each on its own timer (one short on Rage never blocks the others), then Sunder Armor as the
    -- filler (stacks to 5). /startattack matters: on a fresh pull with 0 Rage nothing else can cast,
    -- and auto attack is what builds the first Rage. Bloodthirst (Fury-Prot build only) is left out
    -- of Single Target to fit the 255-character limit; the AoE rotation still has it.
    -- Left out because a macro cannot read Rage: Heroic Strike (>30 Rage, would starve Shield Block
    -- and Revenge), Rend, and Execute (needs a stance swap).
    { name = "Warrior - Protection ST", group = "protwarrior", profile = "Single Target",
      title = "Protection - Single Target", desc = "Shield Block, Revenge, Shield Slam; Sunder, Thunder Clap, shouts.",
      howto = "Defensive Stance, tanking one target. Press steadily: Shield Block and Revenge, Shield Slam when ready, otherwise Thunder Clap, Demoralizing Shout and Battle Shout once per fight, and Sunder Armor (stacks to 5). Press Heroic Strike yourself above 30 Rage; Taunt, Shield Wall and Execute stay on their own keys.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Shield Block", track = { "Sunder Armor", "Thunder Clap", "Demoralizing Shout" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Shield Block",
        "/cast Revenge",
        "/cast Shield Slam",
        "/castsequence reset=combat Thunder Clap, null",
        "/castsequence reset=combat Demoralizing Shout, null",
        "/castsequence reset=combat Battle Shout, null",
        "/cast Sunder Armor",
    } },
    -- AoE (guide AoE priority): Thunder Clap first whenever ready, then Shield Block, Revenge,
    -- Demoralizing Shout every 30 s and Battle Shout every 2 min (before the cooldown spam: with
    -- plenty of Rage, Thunder Clap, Revenge, Shield Slam and Bloodthirst fill every global cooldown
    -- and the shouts never got a turn), then Shield Slam, Bloodthirst, Sunder Armor as filler.
    -- Cleave (>30 Rage) and Retaliation are left to you.
    { name = "Warrior - Protection AOE", group = "protwarrior", profile = "AoE",
      title = "Protection - AoE", desc = "Thunder Clap on cooldown, Shield Block, Revenge, shouts kept up, Sunder.",
      howto = "Defensive Stance, tanking a pack. Press steadily: Thunder Clap whenever ready, Shield Block, Revenge, Demoralizing Shout and Battle Shout once per fight, then Shield Slam, Bloodthirst and Sunder Armor. Press Cleave yourself above 30 Rage; Challenging Shout and Retaliation stay on their own keys.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts.",
      icon = "Thunder Clap", track = { "Thunder Clap", "Demoralizing Shout", "Sunder Armor" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Thunder Clap",
        "/cast Shield Block",
        "/cast Revenge",
        "/castsequence reset=combat Demoralizing Shout, null",
        "/castsequence reset=combat Battle Shout, null",
        "/cast Shield Slam",
        "/cast Bloodthirst",
        "/cast Sunder Armor",
    } },
    ------------------------------------------------------------------ RETRIBUTION PALADIN
    -- From the Forever Retribution Paladin guide (Unsealed Wrath build, single target, priority):
    -- keep Seal of Command up, Judgement on cooldown (it no longer consumes the seal), Hammer of
    -- Wrath below 20% (unusable above, so the press falls through), Holy Strike on cooldown,
    -- Exorcism (only usable on Undead and Demons, skipped otherwise). The seal is cast once at the
    -- start of combat and again every 30 seconds (assumed seal duration). Left to you: the pre-pull
    -- Seal of the Crusader judgement, the Unsealed Wrath swap to Righteousness at 3 stacks (a macro
    -- cannot see stacks or swing timing) and Consecration (mana).
    { name = "Paladin - Retribution ST", group = "retribution", profile = "Single Target",
      title = "Retribution - Single Target", desc = "Seal of Command, Judgement, Hammer of Wrath, Holy Strike, Exorcism.",
      howto = "Melee, one target. Press steadily: Seal of Command at the start of combat and every 30 seconds, then Judgement, Hammer of Wrath (below 20%), Holy Strike and Exorcism (Undead and Demons) on cooldown. Judge Seal of the Crusader before the pull and swap to Seal of Righteousness at 3 Unsealed Wrath stacks yourself.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Seal of Command", track = { "buff:Seal of Command", "Judgement of the Crusader" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat/30 Seal of Command|Seal of Righteousness, null",
        "/cast Judgement",
        "/cast Hammer of Wrath",
        "/cast Holy Strike",
        "/cast Exorcism",
    } },
    -- AoE (guide AoE priority, Unsealed Wrath): the same, with Consecration right after Judgement
    -- whenever it is off cooldown. Holy Wrath is left out (hard cast, resets the swing timer).
    { name = "Paladin - Retribution AOE", group = "retribution", profile = "AoE",
      title = "Retribution - AoE", desc = "Seal of Command, Judgement, Consecration, Hammer of Wrath, Holy Strike.",
      howto = "Melee, packs. Press steadily: Seal of Command at the start of combat and every 30 seconds, then Judgement, Consecration, Hammer of Wrath (below 20%), Holy Strike and Exorcism (Undead and Demons) on cooldown. If mana runs low, use the single-target rotation (no Consecration).",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Consecration", track = { "buff:Seal of Command", "Judgement of the Crusader" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat/30 Seal of Command|Seal of Righteousness, null",
        "/cast Judgement",
        "/cast Consecration",
        "/cast Hammer of Wrath",
        "/cast Holy Strike",
        "/cast Exorcism",
    } },
    ------------------------------------------------------------------ SHOCKADIN (Holy Shock hybrid)
    -- From the Forever Retribution guide, Shockadin tab: one priority for single target and AoE.
    -- Seal of Righteousness (combat start, every 30 s), Divine Favor when ready (off the global
    -- cooldown, makes the next Holy Shock crit), Judgement, Consecration, Holy Strike, Holy Shock,
    -- Hammer of Wrath (below 20%), Exorcism (Undead and Demons). Hammer of Wrath can reset the swing
    -- timer without 5/5 Champion of the Light; the macro cannot time swings.
    { name = "Paladin - Shockadin", group = "shockadin", profile = "Single Target",
      title = "Shockadin - Single Target", desc = "Righteousness, Divine Favor, Judgement, Consecration, Holy Strike, Holy Shock.",
      howto = "Melee (Holy Shock also reaches at range), one target or a pack: the guide uses the same priority for both. Press steadily: Seal of Righteousness at the start of combat and every 30 seconds, Divine Favor when ready, then Judgement, Consecration, Holy Strike, Holy Shock, Hammer of Wrath (below 20%) and Exorcism on cooldown. Judge Seal of the Crusader before the pull yourself.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Holy Shock", track = { "buff:Seal of Righteousness", "Judgement of the Crusader" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat/30 Seal of Righteousness, null",
        "/cast Divine Favor",
        "/cast Judgement",
        "/cast Consecration",
        "/cast Holy Strike",
        "/cast Holy Shock",
        "/cast Hammer of Wrath",
        "/cast Exorcism",
    } },
    -- AoE (4.53): the guide uses one priority for both; for packs Consecration moves to the top so
    -- it is down first on every pull and every time it is ready.
    { name = "Paladin - Shockadin AOE", group = "shockadin", profile = "AoE",
      title = "Shockadin - AoE", desc = "Consecration first, then Righteousness, Divine Favor, Judgement, Holy Strike, Holy Shock.",
      howto = "Melee, a pack. Same priority as Single Target with Consecration first: Consecration whenever ready, Seal of Righteousness at the start of combat and every 30 seconds, Divine Favor, Judgement, Holy Strike, Holy Shock, Hammer of Wrath (below 20%) and Exorcism.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Consecration", track = { "buff:Seal of Righteousness", "Judgement of the Crusader" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Consecration",
        "/castsequence reset=combat/30 Seal of Righteousness, null",
        "/cast Divine Favor",
        "/cast Judgement",
        "/cast Holy Strike",
        "/cast Holy Shock",
        "/cast Hammer of Wrath",
        "/cast Exorcism",
    } },
    ------------------------------------------------------------------ FURY WARRIOR
    -- From the Forever Fury Warrior guide (single target, priority), Berserker Stance: Execute (only
    -- usable below 20%, skipped otherwise), Whirlwind, Bloodthirst; Battle Shout when those are on
    -- cooldown, then again 2 minutes later (assumed shout duration). Left to you because a macro
    -- cannot read Rage or change stance safely: Heroic Strike (>65 Rage), Hamstring (>85 Rage),
    -- Overpower and Rend (Battle Stance), Sunder Armor (only if your party uses it), Death Wish and
    -- Recklessness.
    { name = "Warrior - Fury ST", group = "fury", profile = "Single Target",
      title = "Fury - Single Target", desc = "Execute, Whirlwind, Bloodthirst; Battle Shout each fight.",
      howto = "Berserker Stance, one target. Press steadily: Execute below 20%, otherwise Whirlwind and Bloodthirst on cooldown, Battle Shout once per fight. Press Heroic Strike yourself above 65 Rage (Hamstring above 85); Death Wish in the execute phase.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Bloodthirst", track = { "buff:Battle Shout", "Sunder Armor" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Execute",
        "/cast Whirlwind",
        "/cast Bloodthirst",
        "/castsequence reset=combat Battle Shout, null",
        "/cast [unlearned:Bloodthirst] Heroic Strike",
    } },
    -- AoE (guide AoE priority): Whirlwind first, Execute (only usable on your target below 20%),
    -- Bloodthirst, Battle Shout every 2 minutes. Cleave (>60 Rage) and Overpower (Battle Stance)
    -- are left to you.
    { name = "Warrior - Fury AOE", group = "fury", profile = "AoE",
      title = "Fury - AoE", desc = "Whirlwind, Execute, Bloodthirst; Battle Shout each fight.",
      howto = "Berserker Stance, packs. Press steadily: Whirlwind on cooldown, Execute when your target is below 20%, Bloodthirst, Battle Shout once per fight. Press Cleave yourself above 60 Rage; Death Wish for big pulls.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Whirlwind", track = { "buff:Battle Shout", "Sunder Armor" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Whirlwind",
        "/cast Execute",
        "/cast Bloodthirst",
        "/castsequence reset=combat Battle Shout, null",
        "/cast [unlearned:Whirlwind] Cleave",
    } },
    ------------------------------------------------------------------ ARMS WARRIOR
    -- From the Forever Arms Warrior guide (single target, priority), Battle Stance: Rend once per
    -- target and again after 21 seconds (assumed Rend duration), Mortal Strike, Overpower (only usable
    -- after a dodge, skipped otherwise), Slam, Spearing Strike (after Slam: a macro cannot tell
    -- Giants and Dragonkin apart), Execute woven in below 20% when the others are on cooldown.
    -- Left to you: Heroic Strike (>40 Rage), Sunder Armor, Thunder Clap and Demoralizing Shout
    -- (only if you are the lone Warrior), Recklessness.
    { name = "Warrior - Arms ST", group = "arms", profile = "Single Target",
      title = "Arms - Single Target", desc = "Rend kept up, Mortal Strike, Overpower, Slam, Spearing Strike, Execute.",
      howto = "Battle Stance, one target. Press steadily: Rend on each new target and every 21 seconds, then Mortal Strike, Overpower (after a dodge), Slam, Spearing Strike, and Execute below 20% between them. Press Heroic Strike yourself above 40 Rage (not in the execute phase).",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Mortal Strike", track = { "Rend", "Sunder Armor" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=target/21 Rend, null",
        "/cast Mortal Strike",
        "/cast Overpower",
        "/cast Slam",
        "/cast Spearing Strike",
        "/cast Execute",
        "/cast [unlearned:Mortal Strike] Heroic Strike",
    } },
    -- AoE (guide AoE priority): Rend on your target, Sweeping Strikes when ready, Mortal Strike,
    -- Overpower (after a dodge), Whirlwind, Spearing Strike, Slam. Cleave (>45 Rage and Sweeping
    -- Strikes more than 5 s away) needs Rage and cooldown checks a macro cannot do: press it yourself.
    { name = "Warrior - Arms AOE", group = "arms", profile = "AoE",
      title = "Arms - AoE", desc = "Rend, Sweeping Strikes, Mortal Strike, Overpower, Whirlwind, Slam.",
      howto = "Battle Stance, packs. Press steadily: Rend on your target, Sweeping Strikes when ready, then Mortal Strike, Overpower (after a dodge), Whirlwind, Spearing Strike and Slam. Press Cleave yourself above 45 Rage when Sweeping Strikes is more than 5 seconds away.",
      speed = "Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Sweeping Strikes", track = { "Rend", "Sunder Armor" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=target/21 Rend, null",
        "/cast Sweeping Strikes",
        "/cast Mortal Strike",
        "/cast Overpower",
        "/cast Whirlwind",
        "/cast Spearing Strike",
        "/cast Slam",
        "/cast [unlearned:Sweeping Strikes] Cleave",
    } },
    ------------------------------------------------------------------ AFFLICTION WARLOCK (Wrack build)
    -- From the Forever Affliction Warlock guide (single target, Wrack build, priority): Bane of Agony
    -- (with Amplify Curse whenever it is ready), Corruption, Siphon Life, then channel Wrack. Each
    -- DoT is recast once per target and again when its assumed duration runs out (Agony 24 s,
    -- Corruption 18 s, Siphon Life 30 s, Classic values). Your Curse is left out: it depends on your
    -- raid assignment, lasts minutes, and the 255-character limit is reached. A due DoT stops Wrack, as the guide says; Wrack itself is
    -- never restarted while it channels. Left to you: the pre-pull Shadow Bolt and Shadow Trance
    -- procs (a macro cannot see the proc, and would hard-cast it), your Curse, Life Tap, cooldowns.
    { name = "Warlock - Affliction ST", group = "affliction", profile = "Single Target",
      title = "Affliction - Single Target", desc = "Agony, Corruption, Siphon Life; Wrack between.",
      howto = "No demon (Wrack build), one target. Cast your assigned Curse yourself, then press steadily: Amplify Curse when ready, Bane of Agony, Corruption and Siphon Life when each is due, otherwise Wrack. Cast Shadow Bolt yourself on Shadow Trance procs, Life Tap after a full Wrack when you need mana. On trash that dies fast, skip this and just Corruption plus Wrack.",
      speed = "Tap steadily, about every 0.5 seconds. While Wrack channels a press does nothing unless a DoT is due, which is when the guide says to stop Wrack.",
      icon = "Corruption", track = { "Bane of Agony", "Corruption", "Siphon Life" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast Amplify Curse",
        "/castsequence reset=target/24 Bane of Agony, null",
        "/castsequence reset=target/18 Corruption, null",
        "/castsequence reset=target/30 Siphon Life, null",
        "/cast [nochanneling] Wrack|Shadow Bolt",
    } },
    -- AoE (guide AoE tab, 3+ targets): Hellfire in the pack, or Rain of Fire from range when you
    -- cannot stand in it. Neither is recast while it channels. For 2 targets the guide says DoT the
    -- second one and keep the single-target rotation on the main one.
    { name = "Warlock - Affliction HELLFIRE", group = "affliction", profile = "AoE",
      title = "Affliction - AoE", desc = "Channel Hellfire in the pack.",
      howto = "3 or more targets, standing in the pack. Press to channel Hellfire; pressing again while it channels does nothing. It damages you and can pull mobs off the tank. On packs that live longer than about 20 seconds, DoT each mob first.",
      speed = "Once per Hellfire. Pressing again while it channels does nothing.",
      icon = "Hellfire", track = { "Corruption" }, lines = {
        "/cast [nochanneling] Hellfire",
    } },
    ------------------------------------------------------------------ DEMONOLOGY WARLOCK
    -- From the Forever Demonology Warlock guide. Fire build (Imp out): Bane of Doom (every minute),
    -- Immolate (15 s), Corruption (18 s, assumed Classic durations), Searing Pain filler, which also
    -- keeps Demonic Brand up. Left to you: your Curse, Soul Fire (pre-pull and under Decimation below
    -- 35%: a macro cannot see Decimation), Life Tap (also refills the Imp), the switch to Bane of
    -- Agony in the last minute.
    { name = "Warlock - Demonology FIRE", group = "demonology", profile = "Single Target",
      title = "Demonology - Single Target", desc = "Pet in, Doom, Immolate, Corruption; Searing Pain filler.",
      howto = "Fire build, Imp out, one target. Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Immolate and Corruption when due, otherwise Searing Pain. Below 35% cast Soul Fire yourself whenever Decimation is up; Life Tap when the Imp runs low.",
      speed = "Tap steadily, about every 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Searing Pain", track = { "Bane of Doom", "Immolate", "Corruption" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence reset=target/60 Bane of Doom, null",
        "/castsequence reset=target/15 Immolate, null",
        "/castsequence reset=target/18 Corruption, null",
        "/cast Searing Pain",
    } },
    -- AoE (Demonology guide AoE tab, 3+ targets): same as Affliction, Hellfire in the pack or Rain of
    -- Fire from range. Bane of Agony on mobs still running in is left to you.
    { name = "Warlock - Demonology HELLFIRE", group = "demonology", profile = "AoE",
      title = "Demonology - AoE", desc = "Channel Hellfire in the pack.",
      howto = "3 or more targets next to you. Press to channel Hellfire; pressing again while it channels does nothing. Put Bane of Agony on mobs still running in yourself. Hellfire damages you and can pull mobs off the tank.",
      speed = "Once per Hellfire. Pressing again while it channels does nothing.",
      icon = "Hellfire", track = { "Bane of Agony" }, lines = {
        "/cast [nochanneling] Hellfire",
    } },
    ------------------------------------------------------------------ DESTRUCTION WARLOCK
    -- From the Forever Destruction Warlock guide (single target, priority): pet in, Bane of Doom
    -- (every minute), Immolate (15 s), Corruption (18 s, assumed Classic durations), Conflagrate and
    -- Shadowburn on cooldown (5/5 Shadow and Flame: Immolate stays, the shard is refunded),
    -- Incinerate filler. Left to you: your Curse, pre-pull Soul Fire, Life Tap, the switch to
    -- Amplify Curse + Bane of Agony in the last minute.
    { name = "Warlock - Destruction ST", group = "destruction", profile = "Single Target",
      title = "Destruction - Single Target", desc = "Pet in, Doom, Immolate, Corruption, Conflagrate, Shadowburn; Incinerate.",
      howto = "One target (skip the pet step if you sacrificed it). Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Immolate and Corruption when due, Conflagrate and Shadowburn on cooldown, otherwise Incinerate. Keep 2 Soul Shards; Life Tap in the gaps yourself.",
      speed = "Tap steadily, about every 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Conflagrate", track = { "Bane of Doom", "Immolate", "Corruption" }, lines = {
        "/targetenemy [noharm][dead]",
        "/petattack",
        "/castsequence reset=target/60 Bane of Doom, null",
        "/castsequence reset=target/15 Immolate, null",
        "/castsequence reset=target/18 Corruption, null",
        "/cast Conflagrate",
        "/cast Shadowburn",
        "/cast Incinerate|Shadow Bolt",
    } },
    -- AoE (guide AoE tab, 3+ targets): Bane of Havoc on your target once, then Hellfire in the pack
    -- or Rain of Fire from range, never recast while channelling.
    { name = "Warlock - Destruction HELLFIRE", group = "destruction", profile = "AoE",
      title = "Destruction - AoE", desc = "Bane of Havoc on your target, then Hellfire.",
      howto = "3 or more targets next to you. First press targets the nearest enemy if you have none and puts Bane of Havoc on it, then Hellfire; pressing while it channels does nothing. Hellfire damages you and can pull mobs off the tank.",
      speed = "Once for Havoc, then once per Hellfire. Pressing again while it channels does nothing.",
      icon = "Hellfire", track = { "Bane of Havoc" }, lines = {
        "/targetenemy [noharm][dead]",
        "/castsequence [nochanneling] reset=target Bane of Havoc, null",
        "/cast [nochanneling] Hellfire",
    } },
    ------------------------------------------------------------------ PROTECTION PALADIN
    -- From the Forever Protection Paladin guide (priority). Seal of Fury kept up (cast at the start
    -- of combat and every 30 s, assumed duration; Seal of Righteousness until you learn Seal of
    -- Fury), Judgement on cooldown (off the global cooldown), Consecration, Holy Shock and Holy
    -- Shield (talents: skipped if you do not have them), Holy Strike, Exorcism (Undead and Demons
    -- only, skipped otherwise), Hammer of Wrath (below 20%). Spells you cannot use yet are skipped
    -- by the addon. Left to you: Righteous Fury and your aura before the pull, the pre-pull seal
    -- debuff (Crusader / Wisdom), Holy Wrath, Templar's Bulwark, Swift Judgement, Divine Shield.
    -- Mana: the guide says to drop Consecration first when mana runs low; a macro cannot read
    -- mana, so stop pressing for a moment or use Holy Strike yourself.
    { name = "Paladin - Protection ST", group = "protpaladin", profile = "Single Target",
      title = "Paladin Tank - Single Target", desc = "Seal of Fury, Judgement, Consecration, Holy Shield, Holy Strike.",
      howto = "Righteous Fury and your aura on before the pull. Press steadily: Seal of Fury at the start of combat and every 30 seconds, Judgement, Consecration, Holy Shock, Holy Shield and Holy Strike on cooldown, Exorcism on Undead/Demons, Hammer of Wrath below 20%. Templar's Bulwark and Divine Shield stay on your own keys.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Holy Shield", track = { "buff:Seal of Fury", "buff:Holy Shield" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat/30 Seal of Fury|Seal of Righteousness, null",
        "/cast Judgement",
        "/cast Consecration",
        "/cast Holy Shock",
        "/cast Holy Shield",
        "/cast Holy Strike",
        "/cast Exorcism",
        "/cast Hammer of Wrath",
    } },
    -- AoE (guide AoE priority): the same with Holy Shield before Holy Shock. Holy Wrath (Undead and
    -- Demons, when you are not the one being hit) is left to you.
    { name = "Paladin - Protection AOE", group = "protpaladin", profile = "AoE",
      title = "Paladin Tank - AoE", desc = "Seal of Fury, Judgement, Consecration, Holy Shield, Holy Shock, Holy Strike.",
      howto = "Righteous Fury and your aura on before the pull. Press steadily: Seal of Fury at the start of combat and every 30 seconds, Judgement, Consecration, Holy Shield, Holy Shock and Holy Strike on cooldown, Exorcism on Undead/Demons, Hammer of Wrath below 20%. Holy Wrath on Undead/Demon packs yourself.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Consecration", track = { "buff:Seal of Fury", "buff:Holy Shield" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat/30 Seal of Fury|Seal of Righteousness, null",
        "/cast Judgement",
        "/cast Consecration",
        "/cast Holy Shield",
        "/cast Holy Shock",
        "/cast Holy Strike",
        "/cast Exorcism",
        "/cast Hammer of Wrath",
    } },
    ------------------------------------------------------------------ ENHANCEMENT SHAMAN
    -- From the Forever Enhancement Shaman guide (single target, priority): keep Magma Totem down
    -- (recast every 20 s, assumed duration), keep Flame Shock up (12 s, assumed), Stormstrike on
    -- cooldown, Earth Shock, Fire Nova as filler. Strength of Earth and Windfury Totem are kept up
    -- for the group (every 2 minutes). Lightning Bolt at 5 Maelstrom Weapon stacks is NOT in the
    -- macro: a macro cannot see the stacks, and below 5 it would hard-cast. The timer box shows your
    -- Maelstrom Weapon stacks (x5 = press Lightning Bolt). Rage of the Farseer is left to you.
    { name = "Shaman - Enhancement ST", group = "enhancement", profile = "Single Target",
      title = "Enhancement - Single Target", desc = "Totems each fight, Flame Shock and Earth Shock in turn, Stormstrike, Fire Nova.",
      howto = "Melee, one target. Press steadily: Magma Totem, Strength of Earth and Windfury Totem once per fight, Flame Shock and Earth Shock in turn (Flame Shock every 12 s), Stormstrike on cooldown, Fire Nova. Press Lightning Bolt yourself when the timer box shows Maelstrom Weapon x5. Rage of the Farseer stays on its own key.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Stormstrike", track = { "Flame Shock", "buff:Maelstrom Weapon" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat Magma Totem, null",
        "/castsequence reset=combat Strength of Earth Totem, Windfury Totem, null",
        "/castsequence reset=target Flame Shock, Earth Shock",
        "/cast Stormstrike",
        "/cast Fire Nova",
    } },
    -- AoE (guide AoE priority): Magma Totem kept down, Fire Nova on cooldown, Flame Shock on your
    -- target (tab to the next mob to spread it: a new target gets a fresh Flame Shock), Stormstrike,
    -- Earth Shock. Group totems every 2 minutes. Lightning Bolt at 5 stacks stays yours to press.
    { name = "Shaman - Enhancement AOE", group = "enhancement", profile = "AoE",
      title = "Enhancement - AoE", desc = "Magma Totem, Fire Nova on cooldown, Flame Shock, Stormstrike, Earth Shock.",
      howto = "Melee, packs: stand where Magma Totem hits the most mobs. Press steadily: Magma Totem and group totems once per fight, Fire Nova on cooldown, Flame Shock and Earth Shock in turn (tab to another mob to spread Flame Shock), Stormstrike. Press Lightning Bolt yourself at Maelstrom Weapon x5.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing.",
      icon = "Fire Nova", track = { "Flame Shock", "buff:Maelstrom Weapon" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat Magma Totem, null",
        "/castsequence reset=combat Strength of Earth Totem, Windfury Totem, null",
        "/cast Fire Nova",
        "/castsequence reset=target Flame Shock, Earth Shock",
        "/cast Stormstrike",
    } },
    ------------------------------------------------------------------ ARCANE MAGE
    -- From the Forever Arcane Mage guide (single target, priority). A macro cannot see Heating Up,
    -- Missile Barrage or Arcane Blast stacks, so casts are counted instead:
    --   Fire Blast, Fire Blast, Fire Blast, Pyroblast: each Fire Blast gives a Heating Up stack, so
    --   the fourth step is Pyroblast at 3 stacks; the sequence only moves on when Fire Blast casts.
    --   Arcane Blast x4, then nothing until 6 s after the last one (assumed stack duration): the
    --   guide builds to 4 stacks and lets them run out instead of paying for more at 4.
    -- Arcane Wrath when ready, Scorch otherwise (Fireball until Scorch is learned). Arcane Missiles
    -- on a Missile Barrage proc is left to you: without the proc it is a slow channel (the timer box
    -- shows Missile Barrage). Arcane Power, Presence of Mind and Evocation stay on your own keys.
    { name = "Mage - Arcane Fire ST", group = "arcane", profile = "Single Target",
      title = "Arcane - Single Target", desc = "Fire Blast x3 into Pyroblast, Arcane Wrath, Arcane Blast x4 then Scorch x4.",
      howto = "Arcane Fire build, one target. Press steadily: Fire Blast on cooldown and Pyroblast after every third one (3 Heating Up stacks), Arcane Wrath when ready, Arcane Blast four times then four Scorches while the stacks run out, Scorch to fill. Press Arcane Missiles yourself when the timer box shows Missile Barrage; Arcane Power, Presence of Mind and Evocation stay on your own keys.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Arcane Blast", track = { "buff:Missile Barrage", "buff:Heating Up", "buff:Arcane Blast" }, lines = {
        "/targetenemy [noharm][dead]",
        "/castsequence Fire Blast, Fire Blast, Fire Blast, Pyroblast",
        "/cast Arcane Wrath",
        "/castsequence reset=target Arcane Blast, Arcane Blast, Arcane Blast, Arcane Blast, Scorch|Fireball, Scorch|Fireball, Scorch|Fireball, Scorch|Fireball",
        "/cast Scorch|Fireball",
    } },
    -- AoE (guide AoE section): pre-cast Flamestrike at your mouse pointer once per fight (out of
    -- combat it is the first press; "reset=combat" starts it over after the fight), then spam
    -- Arcane Explosion around you.
    { name = "Mage - Arcane AOE", group = "arcane", profile = "AoE",
      title = "Arcane - AoE", desc = "Flamestrike at your cursor once, then Arcane Explosion.",
      howto = "Packs. Point your mouse where the mobs will gather and press: Flamestrike lands there (the guide pre-casts it while mobs are being grouped), then every press is Arcane Explosion around you, so stand in the pack. Mind your threat and mana.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Arcane Explosion is instant, so it casts on every global cooldown.",
      icon = "Arcane Explosion", track = { "buff:Arcane Blast" }, lines = {
        "/castsequence [@cursor] reset=combat Flamestrike, null",
        "/cast Arcane Explosion",
    } },
    ------------------------------------------------------------------ FROST MAGE
    -- From the Forever Frost Mage guide (single target, priority). Ice Barrier on cooldown (keeps
    -- Frigid Power up; the guide's simplest option), then five Frostbolts into Cone of Cold: each
    -- Frostbolt adds a Winter's Chill stack, so Cone of Cold lands on 5 stacks, and five Frostbolt
    -- casts roughly match Cone of Cold's cooldown. Cone of Cold is a short cone: if you are too far
    -- or it is on cooldown the sequence waits there and the plain Frostbolt line keeps you casting.
    -- Left to you (a macro cannot see procs or cooldown timers): Ice Lance on Fingers of Frost (the
    -- timer box shows it), Cold Snap when Cone of Cold has more than 7 s left, Mana Ruby, Evocation.
    { name = "Mage - Frost ST", group = "frost", profile = "Single Target",
      title = "Frost - Single Target", desc = "Ice Barrier, Frostbolt x5 into Cone of Cold at 5 Winter's Chill.",
      howto = "Frost, one target. Stand close enough for Cone of Cold. Press steadily: Ice Barrier when ready, five Frostbolts then Cone of Cold (5 Winter's Chill stacks), Frostbolt whenever Cone of Cold cannot be cast. Press Ice Lance yourself when the timer box shows Fingers of Frost; Cold Snap, Mana Ruby and Evocation stay on your own keys. Pre-pull: Ice Barrier, then Frostbolt.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Frostbolt", track = { "buff:Fingers of Frost", "buff:Winter's Chill", "buff:Frigid Power" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast Ice Barrier",
        "/castsequence reset=target Frostbolt, Frostbolt, Frostbolt, Frostbolt, Frostbolt, Cone of Cold",
        "/cast Frostbolt",
    } },
    -- AoE (4.53, not from a guide: the Frost guide pages pasted have no AoE section; Classic basics,
    -- on request): Ice Barrier for Frigid Power, Cone of Cold when ready, Blizzard at your mouse
    -- pointer. Nothing is cast while Blizzard channels, so it is never cut short. Arcane Explosion
    -- until Blizzard is learned.
    { name = "Mage - Frost AOE", group = "frost", profile = "AoE",
      title = "Frost - AoE", desc = "Ice Barrier, Cone of Cold, Blizzard at the pointer.",
      howto = "Frost, a pack. Point the mouse at the pack: Ice Barrier when ready, Cone of Cold when ready (face the pack, short range), Blizzard at the pointer otherwise; presses during Blizzard do nothing so it is never cut short. Arcane Explosion until you learn Blizzard. Not from the guide: it has no AoE section.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses while Blizzard channels do nothing.",
      icon = "Blizzard", track = { "buff:Frigid Power", "buff:Fingers of Frost" }, lines = {
        "/cast [nochanneling] Ice Barrier",
        "/cast [nochanneling] Cone of Cold",
        "/cast [nochanneling:Blizzard,@cursor] Blizzard",
        "/cast [unlearned:Blizzard] Arcane Explosion",
    } },
    ------------------------------------------------------------------ FIRE MAGE
    -- From the Forever Fire Mage guide (single target, priority). A macro cannot see Scorch or
    -- Heating Up stacks, so casts are counted:
    --   Pyroblast out of combat is the guide's pre-cast (the pull).
    --   Scorch x5 once per target builds the 5 stacks; then one Scorch every 25 s keeps them up
    --   (the second line casts once after the build, then waits 25 s; one spare Scorch per target).
    --   Fire Blast on cooldown, then Fireball, Fireball, Pyroblast: two Fireballs plus the Fire Blast
    --   cast in that time are the 3 Heating Up stacks, and the loop is about as long as Fire Blast's
    --   cooldown. Pyroblast drops out until learned (Fireball only).
    -- Left to you: Arcane Missiles on Missile Barrage (timer box), Combustion, Evocation.
    { name = "Mage - Fire ST", group = "fire", profile = "Single Target",
      title = "Fire - Single Target", desc = "Pyroblast pre-cast, Scorch to 5, Fire Blast, Fireball x2 into Pyroblast.",
      howto = "Deep Fire, one target. First press out of combat pre-casts Pyroblast. Then press steadily: Scorch to 5 stacks on each new target and one more after every second Pyroblast, Fire Blast on cooldown, Fireball, Fireball, Pyroblast (3 Heating Up stacks). Press Arcane Missiles yourself when the timer box shows Missile Barrage; Combustion and Evocation stay on your own keys.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Pyroblast", track = { "buff:Heating Up", "buff:Missile Barrage", "Scorch" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [nocombat] Pyroblast",
        "/castsequence reset=target Scorch, Scorch, Scorch, Scorch, Scorch, null",
        "/cast Fire Blast",
        "/castsequence Fireball, Fireball, Pyroblast, Fireball, Fireball, Pyroblast, Scorch",
    } },
    -- AoE (guide AoE section): pre-cast Flamestrike at your mouse pointer once per fight, Blast
    -- Wave when ready (talent; skipped if you do not have it), then Arcane Explosion.
    { name = "Mage - Fire AOE", group = "fire", profile = "AoE",
      title = "Fire - AoE", desc = "Flamestrike at the pointer once, Blast Wave, then Arcane Explosion.",
      howto = "Fire, a group of enemies. Point the mouse at the pack: the first press drops Flamestrike there, then press steadily in melee range: Blast Wave when ready (if talented), Arcane Explosion otherwise. Flamestrike comes back after the fight ends.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell.",
      icon = "Flamestrike", track = {}, lines = {
        "/castsequence [@cursor] reset=combat Flamestrike, null",
        "/cast Blast Wave",
        "/cast Arcane Explosion",
    } },
    ------------------------------------------------------------------ SHADOW PRIEST
    -- From the Forever Shadow Priest guide (priority). Nothing runs while Mind Flay channels, so it is
    -- never cut short (the guide: avoid cancelling it). Out of combat the first press pre-casts Mind
    -- Blast. A macro cannot see DoT timers, so SW: Pain is cast on each new target and again 18 s
    -- after (assumed duration). Devouring Plague and Vampiric Embrace are cast on cooldown (the
    -- guide: "used on cooldown for maximum uptime"). Spells not learned yet drop out; Smite fills until Mind Flay is learned.
    -- Left to you: Fade before the pull (optional), Dark Sacrifice and other racials.
    { name = "Priest - Shadow ST", group = "shadow", profile = "Single Target",
      title = "Shadow - Single Target", desc = "Mind Blast pre-cast, SW: Pain, Devouring Plague, Mind Blast, SW: Death, Vampiric Embrace, Mind Flay.",
      howto = "Shadow, one target. First press out of combat pre-casts Mind Blast. Then press steadily: Shadow Word: Pain and Devouring Plague kept up, Mind Blast and Shadow Word: Death on cooldown, Vampiric Embrace kept up, Mind Flay to fill (never cut short). A new target gets Shadow Word: Pain straight away. Fade before the pull is optional and on your own key; watch your health with Shadow Word: Death.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses while Mind Flay channels do nothing (it is never cut short); one near the end of a cast queues the next spell.",
      icon = "Mind Flay", track = { "Shadow Word: Pain", "Devouring Plague", "Vampiric Embrace" }, lines = {
        "/stopmacro [channeling]",
        "/targetenemy [noharm][dead]",
        "/cast [nocombat] Mind Blast",
        "/castsequence reset=target/18 Shadow Word: Pain, null",
        "/cast Devouring Plague",
        "/cast Mind Blast",
        "/cast Shadow Word: Death",
        "/cast Vampiric Embrace",
        "/cast Mind Flay|Smite",
    } },
    -- AoE (guide AoE section): the same priority (the guide: it "does not change substantially").
    -- SW: Pain follows your target, so press Tab to move to the next enemy and the next press puts
    -- SW: Pain on it. Devouring Plague and Vampiric Embrace run on cooldown on whatever you target.
    { name = "Priest - Shadow AOE", group = "shadow", profile = "AoE",
      title = "Shadow - AoE", desc = "SW: Pain on every target you Tab to, Devouring Plague, Mind Blast, SW: Death, Mind Flay.",
      howto = "Shadow, several enemies. Same as single target, but press Tab to move to the next enemy: the next press puts Shadow Word: Pain on it. Devouring Plague and Vampiric Embrace go out on cooldown, so start on the main target. SW: Pain on many targets costs a lot of mana: only Tab to the ones that live long enough.",
      speed = "Tap steadily, about every 0.3 to 0.5 seconds. Presses while Mind Flay channels do nothing (it is never cut short); one near the end of a cast queues the next spell.",
      icon = "Shadow Word: Pain", track = { "Shadow Word: Pain", "Devouring Plague", "Vampiric Embrace" }, lines = {
        "/stopmacro [channeling]",
        "/targetenemy [noharm][dead]",
        "/cast [nocombat] Mind Blast",
        "/castsequence reset=target/18 Shadow Word: Pain, null",
        "/cast Devouring Plague",
        "/cast Mind Blast",
        "/cast Shadow Word: Death",
        "/cast Vampiric Embrace",
        "/cast Mind Flay|Smite",
    } },
}

do
    -- Built-in GSE-style step sequences: { keypress = {...}, steps = { {...}, ... } } becomes a
    -- one-version sequence (sequential steps); "lines" stays as the plain-macro fallback.
    for _, p in ipairs(PRESETS) do
        if p.gse then
            local steps = {}
            for k, st in ipairs(p.gse.steps) do steps[k] = table.concat(st, "\n") end
            p.versions = { default = { fn = "sequential", keypress = table.concat(p.gse.keypress, "\n"),
                keyrelease = table.concat(p.gse.keyrelease or {}, "\n"), pre = "", post = "", steps = steps } }
        end
    end
end

-- Rotations removed in 4.53 (one Single Target + one AoE per spec) and what replaces them: your
-- selected rotation and any of their macros on your bars move to the replacement at login.
local RETIRED = {
    ["Druid - Feral Cat ALL-IN-ONE (no mods)"] = "Druid - Feral Cat ANYWHERE",
    ["Druid - Feral Cat BEHIND (Shred)"] = "Druid - Feral Cat ANYWHERE",
    ["Druid - Feral Cat LEVELLING"] = "Druid - Feral Cat ANYWHERE",
    ["Druid - Bear Tank MAX THREAT"] = "Druid - Bear Tank ALL-IN-ONE (no mods)",
    ["Druid - Bear Tank STEPS"] = "Druid - Bear Tank ALL-IN-ONE (no mods)",
    ["Druid - Bear Tank SMART"] = "Druid - Bear Tank ALL-IN-ONE (no mods)",
    ["Rogue - Combat SMART"] = "Rogue - Combat ALL-IN-ONE (no mods)",
    ["Hunter - Survival WEAVE"] = "Hunter - Survival ST",
    ["Warlock - Affliction SM Ruin"] = "Warlock - Affliction ST",
    ["Warlock - Affliction RAIN"] = "Warlock - Affliction HELLFIRE",
    ["Warlock - Demonology SHADOW"] = "Warlock - Demonology FIRE",
    ["Warlock - Demonology RAIN"] = "Warlock - Demonology HELLFIRE",
    ["Warlock - Destruction RAIN"] = "Warlock - Destruction HELLFIRE",
    ["Mage - Full Arcane ST"] = "Mage - Arcane Fire ST",
    ["Mage - Frostfire ST"] = "Mage - Fire ST",
}
WF.RETIRED = RETIRED

local function build(p)
    -- No #showtooltip line: for a spell this character has not learned it shows the "?" icon
    -- on the action bar. The macro's own icon (set in applyPreset) is used instead.
    -- Spells this character has not learned are left out (WF.filterKnown, Sequences.lua).
    local body = {}
    for _, l in ipairs(p.lines) do body[#body + 1] = l end
    local text = table.concat(body, "\n")
    if WF.filterKnown then text = (WF.filterKnown(text)) end
    return text
end

-- 4.47: a rotation that is ONE macro is put on your bar as that macro's own text (like a macro
-- you write yourself), not as "/click <hidden button>". The hidden-button path kept breaking on
-- this client (key-down /click, load order); plain macros are what work there. Spells you have not
-- learned are left out, and the macro is rewritten when you learn one. Only real step sequences
-- (GSE steps, zone versions like the Smart rotations, your own multi-step sequences) still use the
-- button. Returns the macro text, or nil if the rotation needs the button.
local function plainMacro(p)
    local text
    if p.versions then
        local vs, n = p.versions, 0
        for _ in pairs(vs) do n = n + 1 end
        local d = vs.default
        if n ~= 1 or not d or #(d.steps or {}) ~= 1 or (d.keypress or "") ~= "" or (d.keyrelease or "") ~= ""
            or (d.pre or "") ~= "" or (d.post or "") ~= "" then return nil end
        text = WF.normBlock and WF.normBlock(d.steps[1]) or d.steps[1]
    elseif p.lines then
        text = table.concat(p.lines, "\n")
    else
        return nil
    end
    if WF.filterKnown then text = (WF.filterKnown(text)) end
    return text
end
WF.plainMacro = plainMacro

local function iconFor(name)
    if C_Spell and C_Spell.GetSpellInfo then
        local i = C_Spell.GetSpellInfo(name)
        if i and i.iconID then return i.iconID end
    end
    if GetSpellInfo then
        local _, _, ic = GetSpellInfo(name)
        if ic then return ic end
    end
    return 134400
end

-- iconFor() only finds spells this character has learned. For everything shown to the player
-- (rotation cards, macro icon, minimap, timers) fall back to a fixed icon for the spell, then
-- to a form icon, so nothing shows the "?" icon just because a spell is not learned yet.
local SPELL_ICONS = {
    ["Rake"] = "Ability_Druid_Disembowel", ["Rip"] = "Ability_GhoulFrenzy",
    ["Shred"] = "Spell_Shadow_VampiricAura", ["Claw"] = "Ability_Druid_Rake",
    ["Ferocious Bite"] = "Ability_Druid_FerociousBite", ["Prowl"] = "Ability_Ambush", ["Ravage"] = "Ability_Druid_Ravage", ["Pounce"] = "Ability_Druid_SupriseAttack", ["Maul"] = "Ability_Druid_Maul",
    ["Swipe"] = "INV_Misc_MonsterClaw_03", ["Lacerate"] = "Ability_Druid_Lacerate",
    ["Growl"] = "Ability_Physical_Taunt", ["Enrage"] = "Ability_Druid_Enrage", ["Bear Form"] = "Ability_Racial_BearForm", ["Demoralizing Roar"] = "Ability_Druid_DemoralizingRoar",
    ["Wrath"] = "Spell_Nature_AbolishMagic", ["Starfire"] = "Spell_Arcane_StarFire",
    ["Moonfire"] = "Spell_Nature_StarFall", ["Insect Swarm"] = "Spell_Nature_InsectSwarm",
    ["Hurricane"] = "Spell_Nature_Cyclone", ["Faerie Fire"] = "Spell_Nature_FaerieFire", ["Faerie Fire (Feral)"] = "Spell_Nature_FaerieFire", ["Shifting Power"] = "Ability_Druid_CatForm",
    ["Sinister Strike"] = "Spell_Shadow_RitualOfSacrifice", ["Slice and Dice"] = "Ability_Rogue_SliceDice",
    ["Eviscerate"] = "Ability_Rogue_Eviscerate", ["Blade Flurry"] = "Ability_Warrior_PunishingBlow",
    ["Adrenaline Rush"] = "Spell_Shadow_ShadowWordDominate",
    ["Mutilate"] = "Ability_Rogue_ShadowStrikes", ["Cold Blood"] = "Spell_Ice_Lament",
    ["Aimed Shot"] = "INV_Spear_07", ["Arcane Shot"] = "Ability_ImpalingBolt",
    ["Serpent Sting"] = "Ability_Hunter_Quickshot", ["Hunter's Mark"] = "Ability_Hunter_SniperShot",
    ["Rapid Fire"] = "Ability_Hunter_RunningShot", ["Multi-Shot"] = "Ability_UpgradeMoonGlaive",
    ["Volley"] = "Ability_Marksmanship", ["Bestial Wrath"] = "Ability_Druid_FerociousBite",
    ["Raptor Strike"] = "Ability_MeleeDamage", ["Mongoose Bite"] = "Ability_Hunter_SwiftStrike",
    ["Immolation Trap"] = "Spell_Fire_FlameShock",
    ["Shield Block"] = "Ability_Defend", ["Revenge"] = "Ability_Warrior_Revenge",
    ["Shield Slam"] = "INV_Shield_05", ["Thunder Clap"] = "Spell_Nature_ThunderClap",
    ["Sunder Armor"] = "Ability_Warrior_Sunder", ["Demoralizing Shout"] = "Ability_Warrior_WarCry",
    ["Battle Shout"] = "Ability_Warrior_BattleShout", ["Bloodthirst"] = "Spell_Nature_BloodLust",
    ["Seal of Command"] = "Ability_Warrior_InnerRage", ["Judgement"] = "Spell_Holy_RighteousFury",
    ["Hammer of Wrath"] = "Ability_ThunderClap", ["Exorcism"] = "Spell_Holy_Excorcism_02",
    ["Holy Strike"] = "Spell_Holy_HolySmite",
    ["Holy Shock"] = "Spell_Holy_SearingLight", ["Arcane Blast"] = "Spell_Arcane_Blast", ["Arcane Missiles"] = "Spell_Nature_StarFall", ["Fire Blast"] = "Spell_Fire_Fireball", ["Pyroblast"] = "Spell_Fire_Fireball02", ["Scorch"] = "Spell_Fire_SoulBurn", ["Fireball"] = "Spell_Fire_FlameBolt", ["Arcane Wrath"] = "Spell_Arcane_StarFire", ["Flamestrike"] = "Spell_Fire_SelfDestruct", ["Arcane Explosion"] = "Spell_Nature_WispSplode", ["Frostbolt"] = "Spell_Frost_FrostBolt02", ["Cone of Cold"] = "Spell_Frost_Glacier", ["Ice Barrier"] = "Spell_Ice_Lament", ["Ice Lance"] = "Spell_Frost_FrostBlast", ["Blizzard"] = "Spell_Frost_IceStorm", ["Consecration"] = "Spell_Holy_InnerFire", ["Fan of Knives"] = "Ability_Rogue_FanOfKnives", ["Frostfire Bolt"] = "Ability_Mage_FrostFireBolt", ["Blast Wave"] = "Spell_Holy_Excorcism_02", ["Mind Blast"] = "Spell_Shadow_UnholyFrenzy", ["Shadow Word: Pain"] = "Spell_Shadow_ShadowWordPain", ["Devouring Plague"] = "Spell_Shadow_BlackPlague", ["Shadow Word: Death"] = "Spell_Shadow_DemonicFortitude", ["Vampiric Embrace"] = "Spell_Shadow_UnsummonBuilding", ["Mind Flay"] = "Spell_Shadow_SiphonMana", ["Smite"] = "Spell_Holy_HolySmite", ["Stormstrike"] = "Ability_Shaman_Stormstrike", ["Magma Totem"] = "Spell_Fire_SelfDestruct", ["Flame Shock"] = "Spell_Fire_FlameShock", ["Earth Shock"] = "Spell_Nature_EarthShock", ["Fire Nova"] = "Spell_Fire_SealOfFire", ["Strength of Earth Totem"] = "Spell_Nature_EarthBindTotem", ["Windfury Totem"] = "Spell_Nature_Windfury", ["Lightning Bolt"] = "Spell_Nature_Lightning", ["Maelstrom Weapon"] = "Spell_Shaman_MaelstromWeapon", ["Seal of Fury"] = "Spell_Holy_SealOfFury", ["Holy Shield"] = "Spell_Holy_BlessingOfProtection", ["Whirlwind"] = "Ability_Whirlwind", ["Execute"] = "INV_Sword_48",
    ["Mortal Strike"] = "Ability_Warrior_SavageBlow", ["Rend"] = "Ability_Gouge", ["Overpower"] = "Ability_MeleeDamage", ["Slam"] = "Ability_Warrior_DecisiveStrike", ["Sweeping Strikes"] = "Ability_Rogue_SliceDice",
    ["Corruption"] = "Spell_Shadow_AbominationExplosion", ["Bane of Agony"] = "Spell_Shadow_CurseOfSargeras", ["Siphon Life"] = "Spell_Shadow_Requiem",
    ["Curse of the Elements"] = "Spell_Shadow_ChillTouch", ["Amplify Curse"] = "Spell_Shadow_Contagion",
    ["Shadow Bolt"] = "Spell_Shadow_ShadowBolt", ["Hellfire"] = "Spell_Fire_Incinerate", ["Rain of Fire"] = "Spell_Shadow_RainOfFire",
    ["Bane of Doom"] = "Spell_Shadow_AuraOfDarkness", ["Immolate"] = "Spell_Fire_Immolation",
    ["Searing Pain"] = "Spell_Fire_SoulBurn", ["Soul Fire"] = "Spell_Fire_Fireball02",
    ["Conflagrate"] = "Spell_Fire_Fireball", ["Shadowburn"] = "Spell_Shadow_ScourgeBuild", ["Seal of Righteousness"] = "Ability_ThunderBolt",
}
local GROUP_ICONS = {
    cat = "Ability_Druid_CatForm", bear = "Ability_Racial_BearForm", balance = "Spell_Nature_ForceOfNature",
    rogue = "Ability_BackStab", assassination = "Ability_Rogue_ShadowStrikes", hunter = "Ability_Marksmanship", beastmastery = "Ability_Hunter_BeastCall", survival = "Ability_Hunter_SwiftStrike",
    protwarrior = "Ability_Warrior_DefensiveStance", retribution = "Spell_Holy_AuraOfLight", shockadin = "Spell_Holy_SearingLight", protpaladin = "Spell_Holy_DevotionAura", enhancement = "Spell_Nature_LightningShield", arcane = "Spell_Holy_MagicalSentry", frost = "Spell_Frost_FrostBolt02", fire = "Spell_Fire_FlameBolt", shadow = "Spell_Shadow_ShadowWordPain", fury = "Ability_Racial_Avatar", arms = "Ability_Warrior_SavageBlow", affliction = "Spell_Shadow_DeathCoil", demonology = "Spell_Shadow_Metamorphosis", destruction = "Spell_Shadow_RainOfFire",
}
local function iconOrFallback(name, group)
    local id = iconFor(name or "")
    if id ~= 134400 then return id end
    local path = SPELL_ICONS[name or ""] or GROUP_ICONS[group or ""]
    if path then return "Interface\\Icons\\" .. path end
    return 134400
end

-- The macro's own icon. The macro functions want a spell icon ID or an icon *name*
-- ("Ability_Druid_Disembowel"), not a full "Interface\\Icons\\..." path: a path gave a blank icon
-- for any rotation whose spell this character has not learned.
local function macroIcon(name, group)
    local id = iconFor(name or "")
    if id ~= 134400 then return id end
    return SPELL_ICONS[name or ""] or GROUP_ICONS[group or ""] or 134400
end

-- Create or update the macro, then put it on the cursor.
local function applyPreset(p, pickup, quiet)
    if InCombatLockdown() then say("can't edit macros in combat.") return false end
    local text = plainMacro(p)
    if text then
        if #text > MAX then
            say(("|cffff5555too long:|r %d characters (limit %d). Macro not changed."):format(#text, MAX))
            return false
        end
    else
        -- a real step sequence: the macro clicks the sequence button, which holds the steps
        local ok, err = WF.seqLoad(p)
        if not ok then say("|cffff5555" .. err .. "|r") return false end
        text = WF.clickLine(WF.seqButtonName)
    end
    local icon = macroIcon(p.icon or "", p.group)
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then
        local ok = pcall(CreateMacro, MACRO_NAME, icon, text, true)
        if not ok then ok = pcall(CreateMacro, MACRO_NAME, icon, text, false) end
        if not ok then say("couldn't create the macro (macro slots full?).") return false end
    else
        EditMacro(idx, MACRO_NAME, icon, text) -- name passed explicitly so no client renames it
    end
    ForeverRotationsDB.last = p.name
    ForeverRotationsDB.lastText = text -- what we wrote, to tell later if you edited the macro yourself
    if WF.syncBinding then WF.syncBinding() end -- the key follows: macro or button
    if not quiet then
        say(("macro '%s' set to: %s (%d chars)"):format(MACRO_NAME, p.name, #text))
    end
    if pickup then
        PickupMacro(GetMacroIndexByName(MACRO_NAME))
        say("it's on your cursor: click an action bar slot.")
    end
    if WF.setTracked then WF.setTracked(p.track) end
    if WF.refreshUI then WF.refreshUI() end
    return true
end

local function pickupMacro()
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then say("no macro yet: open /forever and click a rotation.") return false end
    if InCombatLockdown() then say("can't pick up macros in combat.") return false end
    PickupMacro(idx)
    say("macro on your cursor: click a slot on an action bar that does not change with forms.")
    return true
end

-- Each rotation can also have its OWN action-bar macro, so you can put several rotations on
-- different slots (for example Single Target and AoE side by side). The macro is named after the
-- rotation ("FR Cat ST"); with the GSE-style engine it clicks that rotation's own sequence button,
-- otherwise it holds the rotation's macro lines. It always runs the same rotation, whichever one is
-- active in the window.
local SHORT = {
    { "Single Target", "ST" }, { "Multi%-Target", "Multi" }, { "AoE %(Blade Flurry%)", "AoE" },
    { "Feral Cat", "Cat" }, { "Bear Tank", "Bear" }, { "Balance", "Bal" }, { "Assassination", "Assn" },
    { "Marksmanship", "MM" }, { "Beast Mastery", "BM" }, { "Protection", "Prot" }, { "Retribution", "Ret" }, { "Paladin Tank", "PalTank" }, { "Enhancement", "Enh" }, { "Arcane Fire", "ArcFire" }, { "Full Arcane", "FullArc" }, { "Frostfire", "FFB" }, { "Deep Fire", "Deep" }, { "Affliction", "Affl" }, { "Demonology", "Demo" }, { "Destruction", "Destro" }, { "Rain of Fire", "RoF" }, { "Max Threat", "Threat" }, { "Front or Behind", "Any" }, { "GSE Steps", "Steps" }, { "Shockadin %- All%-in%-One", "Shockadin" },
    { " %- ", " " },
}
local function slotMacroName(p)
    local t = p.title or p.name
    for _, r in ipairs(SHORT) do t = t:gsub(r[1], r[2]) end
    local base = ("FR " .. t):sub(1, 16)
    ForeverRotationsDB.slots = ForeverRotationsDB.slots or {}
    for other, used in pairs(ForeverRotationsDB.slots) do -- two different rotations, same name
        if used == base and other ~= p.name then base = base:sub(1, 13) .. " " .. (#base % 10) .. "b" end
    end
    return base
end

local function slotMacroText(p)
    local text = plainMacro(p)
    if text then
        if #text > MAX then return nil, ("too long: %d characters (limit %d)."):format(#text, MAX) end
        return text
    end
    local ok, err = WF.slotLoad(p)
    if not ok then return nil, err end
    return WF.clickLine(WF.slotButtonName(p))
end

local function pickupRotation(p)
    if not p then return false end
    if InCombatLockdown() then say("can't pick up macros in combat.") return false end
    local text, err = slotMacroText(p)
    if not text then say("|cffff5555" .. err .. "|r") return false end
    local mname = slotMacroName(p)
    local icon = macroIcon(p.icon or "", p.group)
    local idx = GetMacroIndexByName(mname)
    if idx == 0 then
        local ok = pcall(CreateMacro, mname, icon, text, true)
        if not ok then ok = pcall(CreateMacro, mname, icon, text, false) end
        if not ok then say("couldn't create the macro (macro slots full?).") return false end
        idx = GetMacroIndexByName(mname)
    else
        EditMacro(idx, mname, icon, text)
    end
    ForeverRotationsDB.slots[p.name] = mname
    PickupMacro(idx)
    say(("'%s' is on your cursor: drop it on any action bar slot. It always runs %s."):format(mname, p.title or p.name))
    return true
end

-- After switching engines, rewrite every rotation macro you placed so it matches.
local function refreshSlotMacros()
    if InCombatLockdown() then return end
    for name, mname in pairs(ForeverRotationsDB.slots or {}) do
        local idx = GetMacroIndexByName(mname)
        local rot
        for _, q in ipairs(WF.allPresets()) do if q.name == name then rot = q end end
        if idx ~= 0 and rot then
            local text = slotMacroText(rot)
            local _, _, body = GetMacroInfo(idx)
            if text and text ~= body then EditMacro(idx, mname, macroIcon(rot.icon or "", rot.group), text) end
        end
    end
end

WF.pickupRotation, WF.refreshSlotMacros = pickupRotation, refreshSlotMacros

-- Rewrite the addon's /click macros (WFRotation and each rotation's own macro) for the current
-- "cast on key down" setting. Out of combat only; called again when combat ends.
local clickPending
function WF.refreshClickMacros()
    if InCombatLockdown() then clickPending = true return end
    clickPending = nil
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx ~= 0 then
        local _, icon, body = GetMacroInfo(idx)
        local want = WF.clickLine(WF.seqButtonName)
        if (body or ""):find("^/click " .. WF.seqButtonName) and body ~= want then
            EditMacro(idx, MACRO_NAME, icon, want)
            ForeverRotationsDB.lastText = want
        end
    end
    refreshSlotMacros()
end
-- 4.57/4.58 Druid Prowl bar: going into Prowl switches the main action bar from the Cat bar (slots
-- 73-84) to the Prowl bar (85-96). A rotation macro on the Cat bar was gone the moment it put you
-- in Prowl, so the next press hit whatever was on the Prowl bar. Each of the addon's macros on the
-- Cat bar is copied to the same button of the Prowl bar (out of combat, with nothing on the cursor),
-- so the same button and key keep running it in Prowl, and it is the Cat bar again after the opener.
-- 4.58: the macro on a button is read by NAME (GetActionText), not from GetActionInfo: on newer
-- clients GetActionInfo gives a macro's current spell instead of the macro, so 4.57 never found
-- the macro and nothing was copied (in Prowl the button was the Prowl bar's own, e.g. Attack).
local CAT_BAR, PROWL_BAR = 73, 85
local function ourMacroAt(slot)
    if not GetActionText or not GetActionInfo then return nil end
    if GetActionInfo(slot) ~= "macro" then return nil end
    local name = GetActionText(slot)
    if not name or name == "" then return nil end
    if name == MACRO_NAME then return name end
    for _, m in pairs(ForeverRotationsDB.slots or {}) do if m == name then return name end end
    return nil
end
local function slotLabel(slot)
    local kind, id = GetActionInfo(slot)
    if not kind then return "empty" end
    if kind == "macro" then return "macro " .. tostring(GetActionText(slot) or "?") end
    if kind == "spell" then return tostring((GetSpellInfo(id)) or ("spell " .. tostring(id))) end
    return kind .. " " .. tostring(id)
end
local mirrorPending, mirrorRetry, mirrorWarned
function WF.mirrorProwlBar()
    if WF.playerClass ~= "DRUID" or not ForeverRotationsDB or not GetActionInfo or not PlaceAction then return end
    if InCombatLockdown() then mirrorPending = true return end -- again when combat ends
    if GetCursorInfo and GetCursorInfo() then
        -- you are still dragging something: try again in a moment
        if not mirrorRetry and C_Timer and C_Timer.After then
            mirrorRetry = true
            C_Timer.After(1, function() mirrorRetry = nil; WF.mirrorProwlBar() end)
        end
        return
    end
    mirrorPending = nil
    for i = 0, 11 do
        local name = ourMacroAt(CAT_BAR + i)
        local idx = name and GetMacroIndexByName(name) or 0
        if name and idx ~= 0 and ourMacroAt(PROWL_BAR + i) ~= name then
            local old = GetActionInfo(PROWL_BAR + i) and slotLabel(PROWL_BAR + i)
            PickupMacro(idx)
            PlaceAction(PROWL_BAR + i)
            ClearCursor() -- PlaceAction puts what was on that button on the cursor
            if ourMacroAt(PROWL_BAR + i) == name then
                WF.say(("macro %s also put on button %d of your Prowl bar, so it still works in Prowl%s."):format(
                    name, i + 1, old and (" (it replaced " .. old .. ")") or ""))
            elseif not mirrorWarned then
                mirrorWarned = true
                WF.say(("could not put macro %s on your Prowl bar (button %d). Use Set key in the window: a key "
                    .. "runs the rotation in every form and in Prowl. /forever bars shows both bars."):format(name, i + 1))
            end
        end
    end
end
-- /forever bars: what is on each button of the Cat bar and the Prowl bar.
function WF.barsInfo()
    if not GetActionInfo then WF.say("this client has no action bar API.") return end
    for i = 0, 11 do
        WF.say(("button %d: Cat bar %s | Prowl bar %s"):format(i + 1, slotLabel(CAT_BAR + i), slotLabel(PROWL_BAR + i)))
    end
end
local mf = CreateFrame("Frame")
WF.listen(mf, "ACTIONBAR_SLOT_CHANGED", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "UPDATE_BONUS_ACTIONBAR")
mf:SetScript("OnEvent", function(_, event)
    if not WF.supported or not ForeverRotationsDB then return end
    if event == "PLAYER_REGEN_ENABLED" and not mirrorPending then return end
    WF.mirrorProwlBar()
    -- bars can still be loading right after login: look again a little later
    if event == "PLAYER_ENTERING_WORLD" and C_Timer and C_Timer.After then C_Timer.After(3, WF.mirrorProwlBar) end
end)

local cm = CreateFrame("Frame")
WF.listen(cm, "CVAR_UPDATE", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD")
cm:SetScript("OnEvent", function(_, event, arg1)
    if not WF.supported or not ForeverRotationsDB then return end
    if event == "CVAR_UPDATE" and tostring(arg1):lower() ~= "actionbuttonusekeydown" then return end
    if event == "PLAYER_REGEN_ENABLED" and not clickPending then return end
    WF.refreshClickMacros()
end)

-- Key binding. For a rotation that is one plain macro the key runs the WFRotation macro; for a
-- step sequence it is bound straight to the sequence button ("CLICK ForeverRotationsSeq:LeftButton").
-- Switching rotations moves the key to what the new one needs. The binding also shows
-- in Esc > Options > Key Bindings > AddOns > Forever Rotations.
BINDING_HEADER_FOREVERROTATIONS = "Forever Rotations"
_G["BINDING_NAME_CLICK ForeverRotationsSeq:LeftButton"] = "Run rotation (sequence button)"

local SEQ_BINDING = "CLICK ForeverRotationsSeq:LeftButton"
local MACRO_BINDING = "MACRO " .. MACRO_NAME

local function activePreset()
    for _, q in ipairs(WF.allPresets and WF.allPresets() or PRESETS) do
        if q.name == ForeverRotationsDB.last then return q end
    end
end

-- A key runs the WFRotation macro when the active rotation is a plain macro, or the sequence
-- button directly when it is a step sequence.
local function bindTarget(useButton)
    if useButton == nil then
        local p = activePreset()
        useButton = not (p and plainMacro(p))
    end
    return useButton and SEQ_BINDING or MACRO_BINDING
end

local function boundKeys()
    return { GetBindingKey(bindTarget()) }
end

-- What a key does in the game's default layout: 1-0, - and = are the main action bar buttons.
local DEFAULT_ACTION = { ["1"] = "ACTIONBUTTON1", ["2"] = "ACTIONBUTTON2", ["3"] = "ACTIONBUTTON3",
    ["4"] = "ACTIONBUTTON4", ["5"] = "ACTIONBUTTON5", ["6"] = "ACTIONBUTTON6", ["7"] = "ACTIONBUTTON7",
    ["8"] = "ACTIONBUTTON8", ["9"] = "ACTIONBUTTON9", ["0"] = "ACTIONBUTTON10", ["-"] = "ACTIONBUTTON11",
    ["="] = "ACTIONBUTTON12" }

local function niceAction(action)
    local n = action and action:match("^ACTIONBUTTON(%d+)$")
    if n then return "Action Button " .. n end
    return action
end

-- Give a key back what it did before we bound it (4.46): Clear used to leave the key with no
-- action at all, so e.g. "1" stopped working on the action bar until the bindings were reset.
local function restoreKey(k)
    local prev = ForeverRotationsDB.keyPrev and ForeverRotationsDB.keyPrev[k]
    if prev == nil then prev = DEFAULT_ACTION[k] end
    if prev and prev ~= "" then SetBinding(k, prev) else SetBinding(k) end
    if ForeverRotationsDB.keyPrev then ForeverRotationsDB.keyPrev[k] = nil end
    return prev
end

local function bindKey(key)
    if InCombatLockdown() then say("can't change key bindings in combat.") return false end
    key = (key or ""):upper():gsub("%s+", "")
    if key == "" then say("usage: /forever bind F") return false end
    if bindTarget() == MACRO_BINDING and GetMacroIndexByName(MACRO_NAME) == 0 then
        say("pick a rotation first, so the macro exists.") return false
    end
    local target = bindTarget()
    local before = GetBindingAction and GetBindingAction(key) or nil
    ForeverRotationsDB.keyPrev = ForeverRotationsDB.keyPrev or {}
    -- one rotation key at a time: give the old key back first
    for _, old in ipairs(boundKeys()) do
        if old ~= key then restoreKey(old) end
    end
    if before ~= target then ForeverRotationsDB.keyPrev[key] = before or "" end
    if SetBinding(key, target) then
        SaveBindings(GetCurrentBindingSet())
        if before and before ~= "" and before ~= target then
            say(key .. " now runs your rotation. It was " .. niceAction(before)
                .. "; Clear (or /forever unbind) gives it back.")
        else
            say(key .. " now runs your rotation (works in every form, no action bar slot needed).")
        end
        if WF.refreshUI then WF.refreshUI() end
        return true
    end
    say("couldn't bind " .. key .. ".")
    return false
end

local function clearKeys()
    if InCombatLockdown() then say("can't change key bindings in combat.") return false end
    local msgs = {}
    for _, k in ipairs(boundKeys()) do
        local prev = restoreKey(k)
        msgs[#msgs + 1] = k .. (prev and prev ~= "" and (" -> " .. niceAction(prev)) or " (no action)")
    end
    SaveBindings(GetCurrentBindingSet())
    say(#msgs > 0 and ("key binding cleared: " .. table.concat(msgs, ", ")) or "no key was bound to the rotation.")
    if WF.refreshUI then WF.refreshUI() end
    return true
end

-- /forever keys: which keys run the rotation, and what each did before.
function WF.listKeys()
    local keys = boundKeys()
    if #keys == 0 then say("no key runs the rotation. Use Set key in the window, or /forever bind <key>.") return end
    for _, k in ipairs(keys) do
        local prev = ForeverRotationsDB.keyPrev and ForeverRotationsDB.keyPrev[k]
        if prev == nil then prev = DEFAULT_ACTION[k] end
        say(k .. " runs your rotation" .. ((prev and prev ~= "") and ("; before that it was " .. niceAction(prev)
            .. " (Clear gives it back)") or "."))
    end
end

-- When the engine changes, move any keys from the old target to the new one.
local function moveBindings(toGSE)
    if InCombatLockdown() then return end
    local from, to = bindTarget(not toGSE), bindTarget(toGSE)
    local moved = false
    for _, k in ipairs({ GetBindingKey(from) }) do SetBinding(k, to); moved = true end
    if moved then SaveBindings(GetCurrentBindingSet()) end
end

-- After switching rotations: move any rotation key to what the new rotation needs.
local function syncBinding()
    if InCombatLockdown() then return end
    local want = bindTarget()
    local other = (want == SEQ_BINDING) and MACRO_BINDING or SEQ_BINDING
    local moved = false
    for _, k in ipairs({ GetBindingKey(other) }) do SetBinding(k, want); moved = true end
    if moved then SaveBindings(GetCurrentBindingSet()) end
end
WF.syncBinding = syncBinding

WF.bindKey, WF.clearKeys, WF.boundKeys, WF.moveBindings = bindKey, clearKeys, boundKeys, moveBindings

-- Shared with UI.lua
WF.presets, WF.build, WF.applyPreset = PRESETS, build, applyPreset
WF.pickup, WF.iconFor, WF.say = pickupMacro, iconFor, say
WF.iconOrFallback = iconOrFallback
WF.macroName = MACRO_NAME


-- "Fast response": a held key never repeats a macro in WoW (one key press = one macro run),
-- so the way to get quick cycles is to make each press register as early as possible:
-- cast on key DOWN, and a 400 ms spell queue so a press made just before the global
-- cooldown ends is queued instead of dropped. Both are normal game options.
local function setFast(on)
    if InCombatLockdown() then say("can't change game options in combat.") return false end
    local db = ForeverRotationsDB
    if on then
        if not db.fastPrev then
            db.fastPrev = { kd = GetCVar("ActionButtonUseKeyDown"), sq = GetCVar("SpellQueueWindow") }
        end
        pcall(SetCVar, "ActionButtonUseKeyDown", 1)
        pcall(SetCVar, "SpellQueueWindow", 400)
    else
        local prev = db.fastPrev
        if prev then -- only restore values we actually saved; never guess defaults
            if prev.kd then pcall(SetCVar, "ActionButtonUseKeyDown", prev.kd) end
            if prev.sq then pcall(SetCVar, "SpellQueueWindow", prev.sq) end
        end
        db.fastPrev = nil
    end
    db.fast = on and true or false
    if WF.seqUpdateKeyDown then WF.seqUpdateKeyDown() end
    say("fast response " .. (on and "ON (cast on key down, 400 ms spell queue)" or "OFF (previous settings restored)") .. ".")
    if WF.refreshUI then WF.refreshUI() end
    return true
end
WF.setFast = setFast
WF.fastOn = function() return ForeverRotationsDB and ForeverRotationsDB.fast end

local function find(q)
    local all = WF.allPresets and WF.allPresets() or PRESETS
    local n = tonumber(q)
    if n and all[n] then return all[n] end
    q = q:lower()
    for _, p in ipairs(all) do
        if p.name:lower():find(q, 1, true) then return p end
    end
end

local function help()
    say("commands (/forever or /wf):")
    print("  (nothing)            - open the window")
    print("  list                 - show presets")
    print("  <number or name>     - set the macro to that preset and pick it up")
    print("  macro                - pick the macro up again")
    print("  show                 - print the macro text")
    print("  try <spell>          - make the macro a single /cast <spell> (for testing)")
    print("  minimap [reset|free|info] - show/hide the button; reset: default spot; free: drag it anywhere; info: where it is")
    print("  fast [off]           - quicker cycles: cast on key down + 400 ms spell queue")
    print("  bleeds [on|off]      - show/hide the debuff / Slice and Dice timers")
    print("  version              - show the installed version")
    print("  keys                 - which keys run the rotation, and what they did before")
    print("  bind <key> / unbind  - bind a key to the rotation (works in every form)")
    print("  debug / diag         - print each press / print the engine state")
    print("  bars                 - Druid: what is on each button of the Cat bar and the Prowl bar")
    print("  spell <name>         - what your spellbook has under that name, and if the rotations use it")
end

local _, PLAYER_CLASS = UnitClass("player")
WF.playerClass = PLAYER_CLASS
WF.supported = (PLAYER_CLASS == "DRUID" or PLAYER_CLASS == "ROGUE" or PLAYER_CLASS == "HUNTER" or PLAYER_CLASS == "WARRIOR" or PLAYER_CLASS == "PALADIN" or PLAYER_CLASS == "WARLOCK" or PLAYER_CLASS == "SHAMAN" or PLAYER_CLASS == "MAGE" or PLAYER_CLASS == "PRIEST")

SLASH_FOREVERROTATIONS1, SLASH_FOREVERROTATIONS2 = "/forever", "/wf"
SlashCmdList.FOREVERROTATIONS = function(input)
    if not WF.supported then
        say("these rotations are for Druids, Rogues, Hunters, Warriors, Paladins, Warlocks, Shamans and Mages only, so there is nothing to set up on this character.")
        return
    end
    local cmd, rest = (input or ""):match("^(%S*)%s*(.-)$")
    local lc = cmd:lower()
    if lc == "" or lc == "ui" then
        if WF.toggleUI then WF.toggleUI() end
    elseif lc == "help" then
        help()
    elseif lc == "list" then
        for i, p in ipairs(WF.allPresets()) do print(("  %d. %s"):format(i, p.title or p.name)) end
    elseif lc == "macro" then
        pickupMacro()
    elseif lc == "minimap" then
        if rest == "reset" then
            if WF.resetMinimap then WF.resetMinimap() end
            say("minimap button shown and moved back to its default spot.")
        elseif rest == "info" then
            if WF.minimapInfo then WF.minimapInfo() end
        elseif rest == "free" then
            local on = WF.toggleMinimapFree and WF.toggleMinimapFree()
            say(on and "button can now be dragged anywhere on the screen (/forever minimap free again to put it back on the minimap)."
                or "button is back on the minimap edge.")
        else
            ForeverRotationsDB.minimapHidden = not ForeverRotationsDB.minimapHidden
            if WF.updateMinimap then WF.updateMinimap() end
            if WF.refreshUI then WF.refreshUI() end
            say("minimap button " .. (ForeverRotationsDB.minimapHidden and "hidden" or "shown") .. ". (/forever minimap reset puts it back in place)")
        end
    elseif lc == "fast" then
        setFast(rest ~= "off")
    elseif lc == "keys" then
        WF.listKeys()
    elseif lc == "version" then
        say("version " .. WF.version .. ".")
    elseif lc == "bleeds" then
        if WF.toggleBleeds then WF.toggleBleeds(rest == "on" and true or (rest == "off" and false or nil)) end
        say("bleed timers " .. ((WF.bleedsShown and WF.bleedsShown()) and "shown (drag to move)" or "hidden") .. ".")
    elseif lc == "show" then
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx == 0 then say("no macro yet.") else
            local _, _, body = GetMacroInfo(idx)
            print(body)
        end
    elseif lc == "debug" then
        ForeverRotationsDB.debug = not ForeverRotationsDB.debug
        say("debug " .. (ForeverRotationsDB.debug and "on: every press prints its step" or "off") .. ".")
    elseif lc == "diag" then
        if WF.seqDiag then WF.seqDiag() end
    elseif lc == "bars" then
        WF.barsInfo()
    elseif lc == "spell" then
        if rest == "" then say("usage: /forever spell <part of a name>, e.g. /forever spell faerie") return end
        local found, n = WF.spellbookFind(rest)
        say(("%d spells in your spellbook; %d match '%s':"):format(n, #found, rest))
        for _, e in ipairs(found) do
            say(("  %s%s - %s"):format(e.name, e.future and " (not learned yet)" or "",
                WF.knowsSpell(e.name) and "the rotations use it" or "the rotations leave it out"))
        end
    elseif lc == "bind" then
        bindKey(rest)
    elseif lc == "unbind" then
        clearKeys()
    elseif lc == "engine" then
        say("the step engine is always used now; the plain-macro option was removed.")
    elseif lc == "try" then
        if rest == "" then say("usage: /forever try <spell name>") return end
        applyPreset({ name = "Test: " .. rest, icon = rest, lines = { "/cast " .. rest } }, true)
    else
        local p = find(input)
        if p then applyPreset(p, true) else say("no preset matches '" .. input .. "'; try /forever list") end
    end
end

-- When you learn a spell (level up, trainer, talents), rebuild the rotations so the new spell is
-- used; spells you do not have are left out. Shapeshifting also fires SPELLS_CHANGED, so this only
-- rebuilds when the set of learned spells in your rotations actually changed.
local knownSig, knownPending
local function knownSignature()
    local parts = {}
    for _, p in ipairs(WF.allPresets and WF.allPresets() or PRESETS) do
        if p.name == ForeverRotationsDB.last or (ForeverRotationsDB.slots and ForeverRotationsDB.slots[p.name]) then
            parts[#parts + 1] = p.name .. "=" .. table.concat(WF.unlearnedSpells and WF.unlearnedSpells(p) or {}, ",")
        end
    end
    table.sort(parts)
    return table.concat(parts, ";")
end

function WF.refreshKnown(force)
    if not WF.supported or not ForeverRotationsDB then return end
    if WF.invalidateSpellbook then WF.invalidateSpellbook() end -- re-read what you have learned
    if InCombatLockdown() then knownPending = true return end
    knownPending = nil
    local sig = knownSignature()
    if not force and sig == knownSig then return end
    knownSig = sig
    -- also on the first check after login: the login load may have run before the spellbook could
    -- be read, so rebuild once with what you really know
    if WF.seqEnsureLoaded then WF.seqEnsureLoaded(true) end
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx ~= 0 then
        local _, _, body = GetMacroInfo(idx)
        for _, p in ipairs(WF.allPresets()) do
            if p.name == ForeverRotationsDB.last and body == ForeverRotationsDB.lastText then
                local want = plainMacro(p)
                if want and want ~= body then applyPreset(p, false, true) end
            end
        end
    end
    if WF.refreshSlotMacros then WF.refreshSlotMacros() end
    if WF.refreshUI then WF.refreshUI() end
end

-- 4.76 (you: "cat only works when I shapeshift out then back in"): at login the macro can be
-- written before the spellbook has loaded, when the game's name lookups still answer "known" for
-- every spell, and on Forever no SPELLS_CHANGED follows when the spellbook arrives; the first one
-- comes with your first shapeshift. So for a minute after each login the addon looks at the
-- spellbook every second and rebuilds the macros whenever the number of spells in it changes.
local watch = CreateFrame("Frame")
local watchLeft, watchTick, watchCount = 0, 0, nil
function WF.watchSpellbook()
    watchLeft, watchTick, watchCount = 60, 0, nil
    watch:Show()
end
watch:SetScript("OnUpdate", function(self, dt)
    watchTick = watchTick + (dt or 0)
    if watchTick < 1 then return end
    watchLeft = watchLeft - watchTick
    watchTick = 0
    if watchLeft <= 0 then self:Hide() return end
    if not WF.supported or not ForeverRotationsDB then return end
    if WF.invalidateSpellbook then WF.invalidateSpellbook() end
    local n = WF.spellbookCount and WF.spellbookCount() or 0
    if n ~= watchCount then
        watchCount = n
        WF.refreshKnown(true)
    end
end)
watch:Hide()

local kf = CreateFrame("Frame")
WF.listen(kf, "SPELLS_CHANGED", "LEARNED_SPELL_IN_TAB", "PLAYER_REGEN_ENABLED")
kf:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_REGEN_ENABLED" and not knownPending then return end
    WF.refreshKnown()
end)

local f = CreateFrame("Frame")
WF.listen(f, "ADDON_LOADED", "PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" and name == "ForeverRotations" then
        ForeverRotationsDB = ForeverRotationsDB or {}
        if not WF.supported then return end -- Druid / Rogue only: no minimap button, timers or chat line
        -- 4.53: rotations removed (one Single Target + one AoE per spec) move to their replacement
        local db = ForeverRotationsDB
        if db.last and RETIRED[db.last] then db.last = RETIRED[db.last] end
        for old, mname in pairs(db.slots or {}) do
            if RETIRED[old] then
                WF.retiredSlots = WF.retiredSlots or {}
                table.insert(WF.retiredSlots, { new = RETIRED[old], macro = mname })
            end
        end
        for _, m in ipairs(WF.retiredSlots or {}) do
            for old, mname in pairs(db.slots) do if mname == m.macro and RETIRED[old] then db.slots[old] = nil end end
        end
        if ForeverRotationsDB.engine == "macro" then
            -- the plain-macro option was removed: switch back once, restore macros and key binding
            ForeverRotationsDB.engine = nil
            WF.migrateEngine = true
        end
        if WF.initUI then WF.initUI() end
        if WF.initBleeds then WF.initBleeds() end
        say("v" .. WF.version .. " loaded. Click the minimap button or type /forever.")
    elseif not WF.supported then
        return
    end
    if event == "PLAYER_ENTERING_WORLD" and WF.watchSpellbook then WF.watchSpellbook() end
    if event == "PLAYER_ENTERING_WORLD" and ForeverRotationsDB and ForeverRotationsDB.fast
        and not InCombatLockdown() then
        -- keep the fast-response game options in place (the game can reset them)
        if GetCVar("SpellQueueWindow") ~= "400" then pcall(SetCVar, "SpellQueueWindow", 400) end
        if GetCVar("ActionButtonUseKeyDown") ~= "1" then pcall(SetCVar, "ActionButtonUseKeyDown", 1) end
    end
    if WF.supported and event == "PLAYER_ENTERING_WORLD" and WF.retiredSlots and not InCombatLockdown() then
        -- 4.53: macros of removed rotations on your bars become the replacement (same bar spot)
        local moves = WF.retiredSlots
        WF.retiredSlots = nil
        ForeverRotationsDB.slots = ForeverRotationsDB.slots or {}
        for _, m in ipairs(moves) do
            local idx = GetMacroIndexByName(m.macro)
            local rot
            for _, q in ipairs(WF.allPresets()) do if q.name == m.new then rot = q end end
            if idx ~= 0 and rot then
                local text = slotMacroText(rot)
                if ForeverRotationsDB.slots[m.new] then
                    if text then EditMacro(idx, m.macro, macroIcon(rot.icon or "", rot.group), text) end
                else
                    local nm = slotMacroName(rot)
                    if text then EditMacro(idx, nm, macroIcon(rot.icon or "", rot.group), text) end
                    ForeverRotationsDB.slots[m.new] = nm
                end
            end
        end
        refreshSlotMacros()
    end
    if WF.supported and event == "PLAYER_ENTERING_WORLD" and WF.migrateEngine and not InCombatLockdown() then
        WF.migrateEngine = nil
        moveBindings(true)
        refreshSlotMacros()
        say("the 'GSE-style sequences' option was removed; your rotation macros and key are back on the step engine.")
    end
    if WF.supported and event == "PLAYER_ENTERING_WORLD" and ForeverRotationsDB and ForeverRotationsDB.last
        and not InCombatLockdown() then
        -- Keep the macro in step with the installed addon version, silently, but only
        -- if you have not edited it yourself (its text still matches what we wrote).
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx ~= 0 then
            local _, _, body = GetMacroInfo(idx)
            for _, p in ipairs(WF.allPresets()) do
                if p.name == ForeverRotationsDB.last then
                    local want = plainMacro(p) or WF.clickLine(WF.seqButtonName)
                    local ours = body == ForeverRotationsDB.lastText
                        or (body or ""):find("^/click " .. WF.seqButtonName) ~= nil
                    if ours and want ~= body then
                        applyPreset(p, false, true)          -- macro is ours and out of date
                    elseif body == want and not plainMacro(p) then
                        WF.seqLoad(p)                         -- load the steps into the button
                    end
                end
            end
        end
    end
end)
