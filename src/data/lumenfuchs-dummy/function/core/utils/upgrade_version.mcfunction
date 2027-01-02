## * AydenTFoxx @ 2025-01-28 .. 2027-01-01
## * 
## * Upgrades the datapack's version to the latest, then forces a "reload" of its settings.


## # COMPATIBILITY FIXES

# Skipping pre-2.1.0 (v10 and below) fixes as they are unable to be triggered :(


## # UPGRADE

## DEBUG: Display feedback
execute if data storage lumenfuchs-dummy:flags { debug_mode: true } run tellraw @a [{ "text": "[" }, { "text": "The Dummy", "color": "gray", "bold": true, "hover_event": { "action": "show_text", "value": [{ "text": "Datapack: " }, { "text": "Lumenfuchs' Dummy", "color": "yellow" }] } }, { "translate": "] Updating datapack version from v%s to v%s.", "with": [ { "score": { "name": "#lumenfuchs_dummy.current_version", "objective": "c.dummy" } }, { "score": { "name": "#lumenfuchs_dummy.target_version", "objective": "c.dummy" } } ] }]

# Remove first load flag
data remove storage lumenfuchs-dummy:flags first_load


# Update to latest
scoreboard players operation #lumenfuchs_dummy.current_version c.dummy = #lumenfuchs_dummy.target_version c.dummy

# Reload datapack
function lumenfuchs-dummy:core/load