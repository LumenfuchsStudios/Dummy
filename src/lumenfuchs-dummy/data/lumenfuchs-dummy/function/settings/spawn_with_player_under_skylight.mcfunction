## * AydenTFoxx @ 2026-12-12 .. 2026-12-24
## * 
## * Allows the dummy entity to spawn when the player is under direct skylight.

# Merry Krismas :P


## Set

# Display notice
execute if data storage lumenfuchs-dummy:flags { dummy: { spawn_with_player_under_skylight: true } } \
		run tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.spawn_with_player_under_skylight.disable", "fallback": "# Player Moonlit Spawning has been disabled.", "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 320" } }

# Disable setting
execute if data storage lumenfuchs-dummy:flags { dummy: { spawn_with_player_under_skylight: true } } run return run data modify storage lumenfuchs-dummy:flags dummy.spawn_with_player_under_skylight set value false


## Reset

# Display notice
tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.spawn_with_player_under_skylight.enable", "fallback": "# Player Moonlit Spawning has been enabled.", "color": "green", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 320" } }

# Enable setting
data modify storage lumenfuchs-dummy:flags dummy.spawn_with_player_under_skylight set value true