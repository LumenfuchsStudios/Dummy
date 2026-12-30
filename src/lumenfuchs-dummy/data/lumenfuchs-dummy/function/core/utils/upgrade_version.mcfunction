## * AydenTFoxx @ 2025-01-28 .. 2026-12-29
## * 
## * Upgrades the datapack's version to the latest, then forces a "reload" of its settings.


## # COMPATIBILITY FIXES

## # UPGRADE

## DEBUG: Display feedback
tellraw @a [{ "text": "[" }, { "text": "The Dummy", "color": "gray", "bold": true, "hover_event": { "action": "show_text", "value": [{ "text": "Datapack: " }, { "text": "Lumenfuchs' Dummy", "color": "yellow" }] } }, { "translate": "] Updating datapack version from v%s to v%s.", "with": [ { "score": { "name": "#lumenfuchs_dummy.current_version", "objective": "dummy_lib.dummy" } }, { "score": { "name": "#lumenfuchs_dummy.target_version", "objective": "dummy_lib.dummy" } } ] }]

# Remove first load flag
data remove storage lumenfuchs-dummy:flags first_load


# Update to latest
scoreboard players operation #lumenfuchs_dummy.current_version c.dummy = #lumenfuchs_dummy.target_version c.dummy

# Reload datapack
function lumenfuchs-dummy:core/load