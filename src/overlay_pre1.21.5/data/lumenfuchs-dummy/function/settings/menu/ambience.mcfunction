## * AydenTFoxx @ 2025-01-15 .. 2027-01-01
## * 
## * Manages ambient sounds of the dummy.

# Merry Crisis :)


$tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 203" } }, \
	{ "translate": "lumenfuchs-dummy.setting.ambience_presence.title", "fallback": "Ambient Sound: ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.ambience_presence.description", "fallback": "The sound played by the Dummy to all nearby players." } } }, \
	{ "text": "$(ambience_presence)", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 310" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 222" } }, \
	{ "translate": "lumenfuchs-dummy.setting.ambience_presence_volume.title", "fallback": "Ambient Sound Volume: ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.ambience_presence_volume.description", "fallback": "The volume of the sound played by the Dummy to all nearby players." } } }, \
	{ "text": "$(ambience_presence_volume)", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 322" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 223" } }, \
	{ "translate": "lumenfuchs-dummy.setting.ambience_presence_pitch.title", "fallback": "Ambient Sound Pitch: ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.ambience_presence_pitch.description", "fallback": "The pitch of the sound played by the Dummy to all nearby players." } } }, \
	{ "text": "$(ambience_presence_pitch)", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 323" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 204" } }, \
	{ "translate": "lumenfuchs-dummy.setting.ambience_target.title", "fallback": "Stalking Sound: ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.ambience_target.description", "fallback": "The sound played by the Dummy to it targeted player." } } }, \
	{ "text": "$(ambience_target)", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 311" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 224" } }, \
	{ "translate": "lumenfuchs-dummy.setting.ambience_target_volume.title", "fallback": "Stalking Sound Volume: ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.ambience_target_volume.description", "fallback": "The volume of the sound played by the Dummy to its targeted player." } } }, \
	{ "text": "$(ambience_target_volume)", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 324" } }, "\n", \
	\
	{ "text": "[<] " , "color": "red", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 225" } }, \
	{ "translate": "lumenfuchs-dummy.setting.ambience_target_pitch.title", "fallback": "Stalking Sound Pitch: ", "color": "gray", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.ambience_target_pitch.description", "fallback": "The pitch of the sound played by the Dummy to its targeted player." } } }, \
	{ "text": "$(ambience_target_pitch)", "color": "yellow", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 325" } }, "\n\n\n", \
	\
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "clickEvent": { "action": "run_command", "value": "/trigger lumenfuchs-dummy.settings set 3" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]