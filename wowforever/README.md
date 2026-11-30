# WoW Forever - Rotation Macro (simple version)

Builds one normal game macro (`WFRotation`) from a preset. No hidden buttons or
secure code: the macro is plain `/castsequence` and `/cast` lines.

Install: copy this folder to `Interface/AddOns/WoWForever`.

```
/forever list            show presets
/forever 1               set the macro to preset 1 and pick it up
/forever feral           or by name (partial names work)
/forever bind F          bind a key to the macro (works in every shapeshift form)
/forever show            print the macro text
```

The macro refreshes itself from the last preset you chose each time you log in or zone.

Feral Cat: hold Alt to cast Ferocious Bite first. The macro does NOT cast Cat Form
(on this client any Cat Form cast while already in cat toggles you out), so shift
into cat yourself.
`/castsequence` only advances when a cast succeeds, so it waits for Energy by itself,
and resets on combat end / target change.

Other classes' presets use Retail spell names; edit the macro in the macro window
if a name differs on your client. Macros are limited to 255 characters.

The earlier version (sequence editor, HUD, secure button) is in the git history.
