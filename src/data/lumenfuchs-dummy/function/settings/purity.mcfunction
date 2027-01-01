## * AydenTFoxx @ 2026-12-24
## * 
## * Toggles Purity mechanics when interacting with the Dummy.

# Merry (almost) Christmas!


## Set

# Display notice
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		run tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.purity.disable", "fallback": "# Purity has been disabled.", "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 321" } }

# Reset tags
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } run tag @a[tag=lumenfuchs-dummy.player.purity] add lumenfuchs-dummy.player.purity_disabled
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } run tag @a[tag=lumenfuchs-dummy.player.purity] remove lumenfuchs-dummy.player.purity

# Disable setting
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } run return run data modify storage lumenfuchs-dummy:flags dummy.purity set value false


## Reset

# Display notice
tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.purity.enable", "fallback": "# Purity has been enabled.", "color": "green", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 321" } }

# Restore tags
tag @a[tag=lumenfuchs-dummy.player.purity_disabled] add lumenfuchs-dummy.player.purity
tag @a[tag=lumenfuchs-dummy.player.purity_disabled] remove lumenfuchs-dummy.player.purity_disabled

# Enable setting
data modify storage lumenfuchs-dummy:flags dummy.purity set value true