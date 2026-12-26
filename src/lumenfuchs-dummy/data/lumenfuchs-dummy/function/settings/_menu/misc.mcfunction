## * AydenTFoxx @ 2025-01-15 .. 2026-12-24
## * 
## * Manages extra features and the world's settings.

# Merry 2026 Christmas!


$tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 214" } }, \
	{ "translate": "lumenfuchs-dummy.setting.forceload_chunks.title", "fallback": "Forceload Chunks: ", "color": "gray", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.setting.forceload_chunks.description", "fallback": "If enabled, the Dummy will always forceload its own chunks." }, "\n", { "translate": "lumenfuchs-dummy.setting.forceload_chunks.additions", "fallback": "May cause higher usage of resources; If your device can't handle the extra chunks being loaded, consider disabling this.", "color": "gold" } ] } }, \
	{ "text": "$(forceload_chunks)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 305" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 218" } }, \
	{ "translate": "lumenfuchs-dummy.setting.griefing.title", "fallback": "Dummy Griefing: ", "color": "gray", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.setting.griefing.description", "fallback": "If enabled, the Dummy can place and break blocks in your world." }, "\n", { "translate": "lumenfuchs-dummy.setting.griefing.additions", "fallback": "Does not affect the initial \"blast\" of an activated Dummy Totem.", "color": "yellow" } ] } }, \
	{ "text": "$(griefing)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 318" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 220" } }, \
	{ "translate": "lumenfuchs-dummy.setting.purity.title", "fallback": "Enable Purity: ", "color": "gray", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.setting.purity.description", "fallback": "If enabled, interactions with the Dummy determine how aggressively it can spawn around the player." }, "\n", { "translate": "lumenfuchs-dummy.setting.purity.additions", "fallback": "Purity is defined per player, and cannot be reset except via commands.", "color": "gray" } ] } }, \
	{ "text": "$(purity)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 320" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 221" } }, \
	{ "translate": "lumenfuchs-dummy.setting.lock_purity.title", "fallback": "Lock Purity: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.lock_purity.description", "fallback": "If enabled, Purity cannot be gained or lost except via commands." } } }, \
	{ "text": "$(lock_purity)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 321" } }, "\n\n\n", \
	\
	{ "text": "[!] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.reset_first_load.warning", "fallback": "Use to fix missing settings issues.", "color": "yellow" } } }, \
	{ "translate": "lumenfuchs-dummy.settings.reset_first_load.title", "fallback": "[ Restore First Load ]", "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.reset_first_load.description", "fallback": "Removes the \"first load\" flag, allowing any missing settings to be set properly." } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 400" } }, "\n\n", \
	{ "text": "[!] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.reset_all_settings.warning", "fallback": "Warning! This is an irreversible action!", "color": "gold" } } }, \
	{ "translate": "lumenfuchs-dummy.settings.reset_all_settings.title", "fallback": "[ Restore All Settings ]", "color": "dark_red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.reset_all_settings.description", "fallback": "Restores all settings to their default values." } }, "click_event": { "action": "suggest_command", "command": "/trigger lumenfuchs-dummy.settings set 500" } }, "\n\n", \
	{ "text": "[!] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.lock_settings.warning", "fallback": "Caution! You cannot undo this without operator permissions!", "color": "red" } } }, \
	{ "translate": "lumenfuchs-dummy.settings.lock_settings.title", "fallback": "[ Disable Settings Editing ]", "color": "dark_red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.lock_settings.description", "fallback": "Locks all settings as read-only. Requires operator privileges." } }, "click_event": { "action": "suggest_command", "command": "/data modify storage lumenfuchs-dummy:flags allow_edit_settings set value false" } }, "\n\n\n", \
	\
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 5" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]