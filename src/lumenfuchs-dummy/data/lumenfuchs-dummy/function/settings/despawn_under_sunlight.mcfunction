## * AydenTFoxx @ 2026-12-24
## * 
## * Allows the Dummy to despawn when exposed to sunlight.

# Merry (almost) Christmas!


## Set

# Display notice
execute if data storage lumenfuchs-dummy:flags { dummy: { despawn_under_sunlight: true } } \
		run tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.despawn_under_sunlight.disable", "fallback": "# Sunlit Despawning has been disabled.", "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 326" } }

# Disable setting
execute if data storage lumenfuchs-dummy:flags { dummy: { despawn_under_sunlight: true } } run return run data modify storage lumenfuchs-dummy:flags dummy.despawn_under_sunlight set value false


## Reset

# Display notice
tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.despawn_under_sunlight.enable", "fallback": "# Sunlit Despawning has been enabled.", "color": "green", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 326" } }

# Enable setting
data modify storage lumenfuchs-dummy:flags dummy.despawn_under_sunlight set value true