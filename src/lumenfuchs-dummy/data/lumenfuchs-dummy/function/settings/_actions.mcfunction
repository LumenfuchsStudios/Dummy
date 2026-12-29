## * AydenTFoxx @ 2025-01-15 .. 2026-12-29
## * 
## * Executes all actions from the settings panel.


##? Legend:
#? - 1..9 -> OPEN (Page #N(1..9))
#? - 11..99 -> OPEN (Sub-page #N(1..9)) OF (Page #N(1..9))
#?
#? - 201..299 -> RESET (Any)
#? - 301..399 -> SET/EDIT (Any)
#?
#? - 300 -> CONFIRM EDIT (Any)
#?
#? - 2001..2999 -> RESET (Appearance)
#? - 3001..3999 -> EDIT (Appearance)
#?
#? - 400 -> RESET (First Load)
#? - 500 -> RESET ALL

#? Multiples of 100 from 100 to 500 are RESERVED action codes (see above)
#? Multiples of 10 from 0 to 90 are RESERVED for future usage


##? Latest non-Appearance SET/RESET: 319/219 (spawn_with_player_under_skylight)


## Display error if allow_edit_settings is disabled
execute if data storage lumenfuchs-dummy:flags { allow_edit_settings: false } \
		run return run tellraw @s { "translate": "lumenfuchs-dummy.settings.read_only", "fallback": "Settings are read-only in this world.", "color": "red", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert? ", "color": "yellow" }, { "translate": "lumenfuchs-dummy.settings.operator_only", "fallback": "(Requires OP)", "color": "red" } ] }, "click_event": { "action": "suggest_command", "command": "/data modify storage lumenfuchs-dummy:flags allow_edit_settings set value true" } }


## * RESET

# Appearance
execute if entity @s[scores={ lumenfuchs-dummy.settings=2010 }] run function lumenfuchs-dummy:settings/utils/bulk_edit_material { setting: "material", material: "black_concrete" }

execute if entity @s[scores={ lumenfuchs-dummy.settings=2011 }] run data modify storage lumenfuchs-dummy:flags dummy.material.head set value black_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2012 }] run data modify storage lumenfuchs-dummy:flags dummy.material.torso set value black_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2013 }] run data modify storage lumenfuchs-dummy:flags dummy.material.left_arm set value black_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2014 }] run data modify storage lumenfuchs-dummy:flags dummy.material.right_arm set value black_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2015 }] run data modify storage lumenfuchs-dummy:flags dummy.material.left_leg set value black_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2016 }] run data modify storage lumenfuchs-dummy:flags dummy.material.right_leg set value black_concrete

execute if entity @s[scores={ lumenfuchs-dummy.settings=2020 }] run function lumenfuchs-dummy:settings/utils/bulk_edit_material { setting: "material_hurt", material: "red_concrete" }

execute if entity @s[scores={ lumenfuchs-dummy.settings=2021 }] run data modify storage lumenfuchs-dummy:flags dummy.material_hurt.head set value red_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2022 }] run data modify storage lumenfuchs-dummy:flags dummy.material_hurt.torso set value red_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2023 }] run data modify storage lumenfuchs-dummy:flags dummy.material_hurt.left_arm set value red_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2024 }] run data modify storage lumenfuchs-dummy:flags dummy.material_hurt.right_arm set value red_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2025 }] run data modify storage lumenfuchs-dummy:flags dummy.material_hurt.left_leg set value red_concrete
execute if entity @s[scores={ lumenfuchs-dummy.settings=2026 }] run data modify storage lumenfuchs-dummy:flags dummy.material_hurt.right_leg set value red_concrete

execute if entity @s[scores={ lumenfuchs-dummy.settings=2010..2016 }] run data modify storage dummy_lib:config dummy set from storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=2020..2026 }] run data modify storage dummy_lib:config dummy set from storage lumenfuchs-dummy:flags dummy

execute if entity @s[scores={ lumenfuchs-dummy.settings=2010..2016 }] as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_hurt] at @s run function dummy_lib:utils/reset_material
execute if entity @s[scores={ lumenfuchs-dummy.settings=2020..2026 }] as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_hurt] at @s run function dummy_lib:utils/reset_material

execute if entity @s[scores={ lumenfuchs-dummy.settings=2010..2016 }] run return run function lumenfuchs-dummy:settings/menu/appearance_i with storage lumenfuchs-dummy:flags dummy.material
execute if entity @s[scores={ lumenfuchs-dummy.settings=2020..2026 }] run return run function lumenfuchs-dummy:settings/menu/appearance_ii with storage lumenfuchs-dummy:flags dummy.material_hurt

# Ambience
execute if entity @s[scores={ lumenfuchs-dummy.settings=203 }] run data modify storage lumenfuchs-dummy:flags dummy.ambience_presence set value block.stone.break
execute if entity @s[scores={ lumenfuchs-dummy.settings=222 }] run data modify storage lumenfuchs-dummy:flags dummy.ambience_presence_volume set value 2.0
execute if entity @s[scores={ lumenfuchs-dummy.settings=223 }] run data modify storage lumenfuchs-dummy:flags dummy.ambience_presence_pitch set value 0.5

execute if entity @s[scores={ lumenfuchs-dummy.settings=204 }] run data modify storage lumenfuchs-dummy:flags dummy.ambience_target set value ambient.soul_sand_valley.additions
execute if entity @s[scores={ lumenfuchs-dummy.settings=224 }] run data modify storage lumenfuchs-dummy:flags dummy.ambience_target_volume set value 1.0
execute if entity @s[scores={ lumenfuchs-dummy.settings=225 }] run data modify storage lumenfuchs-dummy:flags dummy.ambience_target_pitch set value 1.5

execute if entity @s[scores={ lumenfuchs-dummy.settings=203..204 }] run return run function lumenfuchs-dummy:settings/menu/ambience with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=222..225 }] run return run function lumenfuchs-dummy:settings/menu/ambience with storage lumenfuchs-dummy:flags dummy

# Behavior
execute if entity @s[scores={ lumenfuchs-dummy.settings=205 }] run data modify storage lumenfuchs-dummy:flags dummy.stare_player set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=206 }] run data modify storage lumenfuchs-dummy:flags dummy.stare_player_distance set value 128

execute if entity @s[scores={ lumenfuchs-dummy.settings=207 }] run data modify storage lumenfuchs-dummy:flags dummy.stalk_player set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=208 }] run data modify storage lumenfuchs-dummy:flags dummy.stalk_player_distance set value 512
execute if entity @s[scores={ lumenfuchs-dummy.settings=209 }] run data modify storage lumenfuchs-dummy:flags dummy.stalk_player_threshold set value 8

execute if entity @s[scores={ lumenfuchs-dummy.settings=210 }] run data modify storage lumenfuchs-dummy:flags dummy.harm_on_touch set value true

execute if entity @s[scores={ lumenfuchs-dummy.settings=211 }] run data modify storage lumenfuchs-dummy:flags dummy.attack_player set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=212 }] run data modify storage lumenfuchs-dummy:flags dummy.attack_player_distance set value 4

execute if entity @s[scores={ lumenfuchs-dummy.settings=213 }] run data modify storage lumenfuchs-dummy:flags dummy.freeze_when_stared set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=217 }] run data modify storage lumenfuchs-dummy:flags dummy.drop_loot set value true

execute if entity @s[scores={ lumenfuchs-dummy.settings=205..213 }] run return run function lumenfuchs-dummy:settings/menu/behavior with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=217 }] run return run function lumenfuchs-dummy:settings/menu/behavior with storage lumenfuchs-dummy:flags dummy

# Spawning
execute if entity @s[scores={ lumenfuchs-dummy.settings=215 }] run data modify storage lumenfuchs-dummy:flags dummy.natural_spawning set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=216 }] run data modify storage lumenfuchs-dummy:flags dummy.spawn_under_skylight set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=219 }] run data modify storage lumenfuchs-dummy:flags dummy.spawn_with_player_under_skylight set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=226 }] run data modify storage lumenfuchs-dummy:flags dummy.despawn_under_sunlight set value true

execute if entity @s[scores={ lumenfuchs-dummy.settings=215..216 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=219 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=226 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy

# Misc
execute if entity @s[scores={ lumenfuchs-dummy.settings=214 }] run data modify storage lumenfuchs-dummy:flags dummy.forceload_chunks set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=218 }] run data modify storage lumenfuchs-dummy:flags dummy.griefing set value true

execute if entity @s[scores={ lumenfuchs-dummy.settings=220 }] run data modify storage lumenfuchs-dummy:flags dummy.purity set value true
execute if entity @s[scores={ lumenfuchs-dummy.settings=221 }] run data modify storage lumenfuchs-dummy:flags dummy.lock_purity set value false

execute if entity @s[scores={ lumenfuchs-dummy.settings=214 }] run return run function lumenfuchs-dummy:settings/menu/misc with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=218 }] run return run function lumenfuchs-dummy:settings/menu/misc with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=220..221 }] run return run function lumenfuchs-dummy:settings/menu/misc with storage lumenfuchs-dummy:flags dummy

execute if entity @s[scores={ lumenfuchs-dummy.settings=400 }] run data remove storage lumenfuchs-dummy:flags first_load

execute if entity @s[scores={ lumenfuchs-dummy.settings=500 }] run data remove storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=500 }] run data remove storage lumenfuchs-dummy:flags first_load
execute if entity @s[scores={ lumenfuchs-dummy.settings=500 }] run data remove storage lumenfuchs-dummy:flags first_load_true
execute if entity @s[scores={ lumenfuchs-dummy.settings=500 }] run data remove storage lumenfuchs-dummy:flags first_load_settings

execute if entity @s[scores={ lumenfuchs-dummy.settings=500 }] run data remove storage dummy_lib:config dummy

execute if entity @s[scores={ lumenfuchs-dummy.settings=400..500 }] run return run schedule function lumenfuchs-dummy:core/load 20t


## * SET

# Behavior
execute as @s[scores={ lumenfuchs-dummy.settings=301 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "stare_player", value: 301, name: "Staring" }
execute as @s[scores={ lumenfuchs-dummy.settings=302 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "stalk_player", value: 302, name: "Stalking" }
execute as @s[scores={ lumenfuchs-dummy.settings=303 }] run function lumenfuchs-dummy:settings/harm_on_touch
execute as @s[scores={ lumenfuchs-dummy.settings=304 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "attack_player", value: 304, name: "Violence" }

execute as @s[scores={ lumenfuchs-dummy.settings=307 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "freeze_when_stared", value: 307, name: "Weeping" }
execute as @s[scores={ lumenfuchs-dummy.settings=317 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "drop_loot", value: 317, name: "Dummy Loot" }

execute if entity @s[scores={ lumenfuchs-dummy.settings=301..304 }] run return run function lumenfuchs-dummy:settings/menu/behavior with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=307 }] run return run function lumenfuchs-dummy:settings/menu/behavior with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=317 }] run return run function lumenfuchs-dummy:settings/menu/behavior with storage lumenfuchs-dummy:flags dummy

# Spawning
execute as @s[scores={ lumenfuchs-dummy.settings=306 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "natural_spawning", value: 306, name: "Natural Spawning" }
execute as @s[scores={ lumenfuchs-dummy.settings=316 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "spawn_under_skylight", value: 316, name: "Moonlit Spawning" }
execute as @s[scores={ lumenfuchs-dummy.settings=319 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "spawn_with_player_under_skylight", value: 319, name: "Player Moonlit Spawning" }
execute as @s[scores={ lumenfuchs-dummy.settings=326 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "despawn_under_sunlight", value: 326, name: "Sunlit Despawning" }

execute if entity @s[scores={ lumenfuchs-dummy.settings=306 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=316 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=319 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=326 }] run return run function lumenfuchs-dummy:settings/menu/spawning with storage lumenfuchs-dummy:flags dummy

# Misc
execute as @s[scores={ lumenfuchs-dummy.settings=305 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "forceload", value: 305, name: "Force-loading" }
execute as @s[scores={ lumenfuchs-dummy.settings=318 }] run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "griefind", value: 318, name: "Vandalism" }

execute as @s[scores={ lumenfuchs-dummy.settings=320 }] run function lumenfuchs-dummy:settings/purity
execute as @s[scores={ lumenfuchs-dummy.settings=321 }] run function lumenfuchs-dummy:settings/lock_purity

execute if entity @s[scores={ lumenfuchs-dummy.settings=305 }] run return run function lumenfuchs-dummy:settings/menu/misc with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=318 }] run return run function lumenfuchs-dummy:settings/menu/misc with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=320..321 }] run return run function lumenfuchs-dummy:settings/menu/misc with storage lumenfuchs-dummy:flags dummy


## * EDIT

# Appearance
execute as @s[scores={ lumenfuchs-dummy.settings=3080 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_all" }

execute as @s[scores={ lumenfuchs-dummy.settings=3081 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material.head" }
execute as @s[scores={ lumenfuchs-dummy.settings=3082 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material.torso" }
execute as @s[scores={ lumenfuchs-dummy.settings=3083 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material.left_arm" }
execute as @s[scores={ lumenfuchs-dummy.settings=3084 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material.right_arm" }
execute as @s[scores={ lumenfuchs-dummy.settings=3085 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material.left_leg" }
execute as @s[scores={ lumenfuchs-dummy.settings=3086 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material.right_leg" }

execute as @s[scores={ lumenfuchs-dummy.settings=3090 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt_all" }

execute as @s[scores={ lumenfuchs-dummy.settings=3091 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt.head" }
execute as @s[scores={ lumenfuchs-dummy.settings=3092 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt.torso" }
execute as @s[scores={ lumenfuchs-dummy.settings=3093 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt.left_arm" }
execute as @s[scores={ lumenfuchs-dummy.settings=3094 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt.right_arm" }
execute as @s[scores={ lumenfuchs-dummy.settings=3095 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt.left_leg" }
execute as @s[scores={ lumenfuchs-dummy.settings=3096 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "material_hurt.right_leg" }

# Ambience
execute as @s[scores={ lumenfuchs-dummy.settings=310 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "ambience_presence" }
execute as @s[scores={ lumenfuchs-dummy.settings=322 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "ambience_presence_volume" }
execute as @s[scores={ lumenfuchs-dummy.settings=323 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "ambience_presence_pitch" }
execute as @s[scores={ lumenfuchs-dummy.settings=311 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "ambience_target" }
execute as @s[scores={ lumenfuchs-dummy.settings=324 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "ambience_target_volume" }
execute as @s[scores={ lumenfuchs-dummy.settings=325 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "ambience_target_pitch" }

# Behavior
execute as @s[scores={ lumenfuchs-dummy.settings=312 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "stare_player_distance" }

execute as @s[scores={ lumenfuchs-dummy.settings=313 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "stalk_player_distance" }
execute as @s[scores={ lumenfuchs-dummy.settings=314 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "stalk_player_threshold" }

execute as @s[scores={ lumenfuchs-dummy.settings=315 }] run return run function lumenfuchs-dummy:settings/utils/give_edit_book { setting: "attack_player_distance" }

## (Confirm Setting)

# Fail if no book is held
execute as @s[scores={ lumenfuchs-dummy.settings=300 }] unless items entity @s weapon.mainhand writable_book \
		run return run tellraw @s { "translate": "lumenfuchs-dummy.settings.confirm_edit_fail_other", "fallback": "You must hold the book to edit this setting!", "color": "red" }

# Write to storage
execute as @s[scores={ lumenfuchs-dummy.settings=300 }] run function lumenfuchs-dummy:settings/utils/write_to_storage with entity @s SelectedItem.components.minecraft:custom_data."lumenfuchs-dummy.settings_dummy"

## Overwrite Materials settings when "material_all" is present
execute if data storage lumenfuchs-dummy:flags dummy.material_all run function lumenfuchs-dummy:settings/utils/bulk_replace_material { setting: "material" }
execute if data storage lumenfuchs-dummy:flags dummy.material_hurt_all run function lumenfuchs-dummy:settings/utils/bulk_replace_material { setting: "material_hurt" }