## * AydenTFoxx @ 2026-12-24 .. 2027-01-01
## * 
## * Toggles Purity mechanics when interacting with the Dummy.

# Merry (almost) Christmas!


## Set

# Display notice
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } \
		run tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.lock_purity.disable", "fallback": "# Purity has been unlocked.", "color": "green", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 321" } }

# Disable setting
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run return run data modify storage lumenfuchs-dummy:flags dummy.lock_purity set value false


## Reset

# Display notice
tellraw @s { "translate": "lumenfuchs-dummy.toggle_setting.lock_purity.enable", "fallback": "# Purity has been locked.", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_revert", "fallback": "Revert?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 321" } }

# Enable setting
data modify storage lumenfuchs-dummy:flags dummy.lock_purity set value true