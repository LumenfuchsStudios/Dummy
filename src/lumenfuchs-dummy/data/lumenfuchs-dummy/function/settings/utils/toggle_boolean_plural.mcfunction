## * AydenTFoxx @ 2026-12-29
## * 
## * Toggles the specified boolean setting (plural name alternate version).

##? Function Arguments:
#? id: The identifier of the setting to be toggled.
#? value: The trigger value for reverting the toggle (when clicking the toggle message).
#? name: The user-friendly short name of the setting to be toggled.


## Set

# Display notice
$execute if data storage lumenfuchs-dummy:flags { dummy: { $(id): true } } \
		run tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.$(id).disable", "fallback": "# $(name) have been disabled.", "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set $(value)" } }

# Disable setting
$execute if data storage lumenfuchs-dummy:flags { dummy: { $(id): true } } run return run data modify storage lumenfuchs-dummy:flags dummy.$(id) set value false


## Reset

# Display notice
$tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.$(id).enable", "fallback": "# $(name) have been enabled.", "color": "green", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set $(value)" } }

# Enable setting
$data modify storage lumenfuchs-dummy:flags dummy.$(id) set value true