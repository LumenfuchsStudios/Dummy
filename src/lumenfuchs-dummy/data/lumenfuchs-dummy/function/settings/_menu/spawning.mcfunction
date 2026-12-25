## * AydenTFoxx @ 2026-12-24
## * 
## * Manages spawning rules for the Dummy.

# Merry 2026 Christmas!


$tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 215" } }, \
	{ "translate": "lumenfuchs-dummy.setting.natural_spawning.title", "fallback": "Natural Spawning: ", "color": "gray", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.setting.natural_spawning.description", "fallback": "If enabled, the Dummy can spawn on particularly dark areas." }, "\n", { "translate": "lumenfuchs-dummy.setting.natural_spawning.additions", "fallback": "Works best in caves and when there is no light near the player.", "color": "gray" } ] } }, \
	{ "text": "$(natural_spawning)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 306" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 216" } }, \
	{ "translate": "lumenfuchs-dummy.setting.spawn_under_skylight.title", "fallback": "Spawn Under Skylight: ", "color": "gray", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.setting.spawn_under_skylight.description", "fallback": "If enabled, the Dummy can spawn in blocks exposed to the sky." }, "\n", { "translate": "lumenfuchs-dummy.setting.spawn_under_skylight.additions", "fallback": "Requires \"Natural Spawning\" to be enabled to work.", "color": "yellow" } ] } }, \
	{ "text": "$(spawn_under_skylight)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 316" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 219" } }, \
	{ "translate": "lumenfuchs-dummy.setting.spawn_with_player_under_skylight.title", "fallback": "Spawn With Player Under Skylight: ", "color": "gray", "hover_event": { "action": "show_text", "value": [ { "translate": "lumenfuchs-dummy.setting.spawn_with_player_under_skylight.description", "fallback": "If enabled, the Dummy can spawn around a player who is exposed to the sky." }, "\n", { "translate": "lumenfuchs-dummy.setting.spawn_with_player_under_skylight.additions", "fallback": "Requires \"Natural Spawning\" to be enabled to work.", "color": "yellow" } ] } }, \
	{ "text": "$(spawn_with_player_under_skylight)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 319" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 226" } }, \
	{ "translate": "lumenfuchs-dummy.setting.despawn_under_sunlight.title", "fallback": "Despawn Under Sunlight: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.despawn_under_sunlight.description", "fallback": "If enabled, naturally-spawned Dummies will immediately despawn upon exposure to daylight." } } }, \
	{ "text": "$(despawn_under_sunlight)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 326" } }, "\n\n\n", \
	\
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 6" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]