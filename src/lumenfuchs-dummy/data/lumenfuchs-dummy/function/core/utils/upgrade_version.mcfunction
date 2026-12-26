## * AydenTFoxx @ 2025-01-28 .. 2025-04-01
## * 
## * Upgrades the datapack's version to the latest, then forces a "reload" of its settings.


## # COMPATIBILITY FIXES

## Set "current version" to 1 (1.0.0) if none is present
execute unless score #lumenfuchs_dummy.current_version dummy_lib.dummy matches 1.. run scoreboard players set #lumenfuchs_dummy.current_version dummy_lib.dummy 1


## Fix `dummy.material` and `dummy.material_hurt` flags from versions 1.2.2 and earlier

# Move old value to new "_all" flags
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run data modify storage lumenfuchs-dummy:flags dummy.material_all set from storage lumenfuchs-dummy:flags dummy.material
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run data modify storage lumenfuchs-dummy:flags dummy.material_hurt_all set from storage lumenfuchs-dummy:flags dummy.material_hurt

# Remove old (incompatible) flags
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run data remove storage lumenfuchs-dummy:flags dummy.material
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run data remove storage lumenfuchs-dummy:flags dummy.material_hurt

# Set new flags to former value
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run function lumenfuchs-dummy:settings/_utils/bulk_replace_material { setting: "material" }
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run function lumenfuchs-dummy:settings/_utils/bulk_replace_material { setting: "material_hurt" }

# DEBUG: Notify users
execute if data storage lumenfuchs-dummy:flags { debug_mode: true } if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..5 run tellraw @a [{ "text": "[" }, { "text": "The Dummy", "color": "gray", "bold": true, "hover_event": { "action": "show_text", "value": [{ "text": "Datapack: " }, { "text": "lumenfuchs-dummy", "color": "black", "obfuscated": true }] } }, { "text": "] Migrated " }, { "text": "dummy.material", "color": "gray" }, { "text": " and " }, { "text": "dummy.material_hurt", "color": "gray" }, { "text": " to new " }, { "text": "v1.3+", "color": "yellow" }, { "text": " format." } ]


## Upgrade namespace from v1.6.0 and prior

# Migrate settings
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data modify storage lumenfuchs-dummy:flags dummy set from storage lumenfuchs:flags dummy
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data modify storage lumenfuchs-dummy:flags allow_edit_settings set from storage lumenfuchs:flags allow_edit_settings
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data modify storage lumenfuchs-dummy:flags debug_mode set from storage lumenfuchs:flags debug_mode
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data modify storage lumenfuchs-dummy:flags first_load set from storage lumenfuchs:flags first_load
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data modify storage lumenfuchs-dummy:flags first_load_true set from storage lumenfuchs:flags first_load_true
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data modify storage lumenfuchs-dummy:flags first_load_settings set from storage lumenfuchs:flags first_load_settings

# Remove old storage
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data remove storage lumenfuchs:flags dummy
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data remove storage lumenfuchs:flags allow_edit_settings
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data remove storage lumenfuchs:flags debug_mode
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data remove storage lumenfuchs:flags first_load
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data remove storage lumenfuchs:flags first_load_true
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run data remove storage lumenfuchs:flags first_load_settings

# Replace tags
execute if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run function lumenfuchs-dummy:core/utils/upgrade_tags

# DEBUG: Notify users
execute if data storage lumenfuchs-dummy:flags { debug_mode: true } if score #lumenfuchs_dummy.current_version dummy_lib.dummy matches ..9 run tellraw @a [{ "text": "[" }, { "text": "The Dummy", "color": "gray", "bold": true, "hover_event": { "action": "show_text", "value": [{ "text": "Datapack: " }, { "text": "lumenfuchs-dummy", "color": "black", "obfuscated": true }] } }, { "text": "] Migrated tags from namespace " }, { "text": "lumenfuchs", "color": "green" }, { "text": " to "},  { "text": "lumenfuchs-dummy", "color": "green" }, { "text": " for "}, { "text": "v2.0+", "color": "yellow" }, { "text": " compliance." } ]


## # UPGRADE

## DEBUG: Display feedback
tellraw @a [{ "text": "[" }, { "text": "The Dummy", "color": "gray", "bold": true, "hover_event": { "action": "show_text", "value": [{ "text": "Datapack: " }, { "text": "Lumenfuchs' Dummy", "color": "yellow" }] } }, { "translate": "] Updating datapack version from v%s to v%s.", "with": [ { "score": { "name": "#lumenfuchs_dummy.current_version", "objective": "dummy_lib.dummy" } }, { "score": { "name": "#lumenfuchs_dummy.target_version", "objective": "dummy_lib.dummy" } } ] }]

# Remove first load flag
data remove storage lumenfuchs-dummy:flags first_load


# Update to latest
scoreboard players operation #lumenfuchs_dummy.current_version dummy_lib.dummy = #lumenfuchs_dummy.target_version dummy_lib.dummy

# Reload datapack
function lumenfuchs-dummy:core/load