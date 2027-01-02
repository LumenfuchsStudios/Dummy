## * AydenTFoxx @ 2025-01-15 .. 2025-04-01
## * 
## * Manages the dummy's various behaviors.


$tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 205" } }, \
	{ "translate": "lumenfuchs-dummy.setting.stare_player.title", "fallback": "Dummy Stares Player: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.stare_player.description", "fallback": "If enabled, the Dummy will always look at the nearest player." } } }, \
	{ "text": "$(stare_player)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 301" } }, "\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 206" } }, \
	{ "translate": "lumenfuchs-dummy.setting.stare_player_distance.title", "fallback": "Dummy Staring Distance: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.stare_player_distance.description", "fallback": "How far can the Dummy stare players." } } }, \
	{ "text": "$(stare_player_distance)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 312" } }, "\n\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 207" } }, \
	{ "translate": "lumenfuchs-dummy.setting.stalk_player.title", "fallback": "Dummy Stalks Player: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.stalk_player.description", "fallback": "If enabled, the Dummy will walk towards the nearest player." } } }, \
	{ "text": "$(stalk_player)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 302" } }, "\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 208" } }, \
	{ "translate": "lumenfuchs-dummy.setting.stalk_player_distance.title", "fallback": "Dummy Stalking Distance: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.stalk_player_distance.description", "fallback": "How far can the Dummy stalk a player." } } }, \
	{ "text": "$(stalk_player_distance)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 313" } }, "\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 209" } }, \
	{ "translate": "lumenfuchs-dummy.setting.stalk_player_threshold.title", "fallback": "Dummy Stalking Threshold: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.stalk_player_threshold.description", "fallback": "The max distance a Dummy will approach a player before stopping." } } }, \
	{ "text": "$(stalk_player_threshold)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 314" } }, "\n\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 213" } }, \
	{ "translate": "lumenfuchs-dummy.setting.freeze_when_stared.title", "fallback": "Weeping Dummy: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.freeze_when_stared.description", "fallback": "If enabled, the Dummy will not move while being looked at." } } }, \
	{ "text": "$(freeze_when_stared)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 307" } }, "\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 217" } }, \
	{ "translate": "lumenfuchs-dummy.setting.drop_loot.title", "fallback": "Dummy Drops Loot: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.drop_loot.description", "fallback": "If enabled, the Dummy may drop unique items upon death." } } }, \
	{ "text": "$(drop_loot)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 317" } }, "\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 210" } }, \
	{ "translate": "lumenfuchs-dummy.setting.harm_on_touch.title", "fallback": "Dummy Hurts on Touch: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.harm_on_touch.description", "fallback": "If enabled, the Dummy has a thorns-like effect against all creatures." } } }, \
	{ "text": "$(harm_on_touch)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 303" } }, "\n\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 211" } }, \
	{ "translate": "lumenfuchs-dummy.setting.attack_player.title", "fallback": "Dummy \"Attacks\" Player: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.attack_player.description", "fallback": "If enabled, the Dummy will perform an \"attack\" ability when near a player." } } }, \
	{ "text": "$(attack_player)", "color": "aqua", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_toggle", "fallback": "Toggle setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 304" } }, "\n", \
    \
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 212" } }, \
	{ "translate": "lumenfuchs-dummy.setting.attack_player_distance.title", "fallback": "Dummy \"Attack\" Distance: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.attack_player_distance.description", "fallback": "How close the Dummy needs to be to perform its \"attack\" ability." } } }, \
	{ "text": "$(attack_player_distance)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 315" } }, "\n\n\n", \
    \
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 4" } }, "\n\n", \
    \
	{ "text": "--------------------------", "color": "dark_gray" } \
]