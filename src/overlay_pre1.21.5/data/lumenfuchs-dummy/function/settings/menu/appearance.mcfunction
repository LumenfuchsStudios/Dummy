## * AydenTFoxx @ 2025-01-15 .. 2027-01-01
## * 
## * Manages the dummy's materials.


tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset_bulk", "fallback": "Reset all to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 2010" } }, \
	{ "text": "[*] " , "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit_bulk", "fallback": "Edit all settings to one value?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 3080" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.title", "fallback": "Dummy Material... ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material.description", "fallback": "Change the block textures used by the Dummy."} }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 21" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset_bulk", "fallback": "Reset all to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 2020" } }, \
	{ "text": "[*] " , "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit_bulk", "fallback": "Edit all settings to one value?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 3090" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material_hurt.title", "fallback": "Dummy Hurt Material... ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material_hurt.description", "fallback": "Change the \"hurt overlay\" displayed by the Dummy when hit by a player."} }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 22" } }, "\n\n\n", \
	\
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 2" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]