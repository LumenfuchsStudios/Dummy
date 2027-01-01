## * AydenTFoxx @ 2025-01-31 .. 2025-04-01
## * 
## * Manages the Dummy's body's materials.


$tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2011" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.head.title", "fallback": "Head: ", "color": "gray", "hover_event": { "action": "show_text", "value": [{ "translate": "lumenfuchs-dummy.setting.material.head.description", "fallback": "The block texture of the Dummy's head." }, "\n", { "translate": "lumenfuchs-dummy.setting.material.head.additions", "fallback": "The Seeker's worn Pumpkin is unaffected by this setting.", "color": "gray" }] } }, \
	{ "text": "$(head)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3081" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2012" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.torso.title", "fallback": "Torso: ", "color": "gray", "hover_event": { "action": "show_text", "value": [{ "translate": "lumenfuchs-dummy.setting.material.torso.description", "fallback": "The block texture of the Dummy's torso." }, "\n", { "translate": "lumenfuchs-dummy.setting.material.torso.additions", "fallback": "This also defines the hurt particles of the Dummy.", "color": "gray" }] } }, \
	{ "text": "$(torso)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3082" } }, "\n\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2013" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.left_arm.title", "fallback": "Left Arm: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material.left_arm.description", "fallback": "The block texture of the Dummy's left arm." } } }, \
	{ "text": "$(left_arm)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3083" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2014" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.right_arm.title", "fallback": "Right Arm: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material.right_arm.description", "fallback": "The block texture of the Dummy's right arm." } } }, \
	{ "text": "$(right_arm)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3084" } }, "\n\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2015" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.left_leg.title", "fallback": "Left Leg: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material.left_leg.description", "fallback": "The block texture of the Dummy's left leg." } } }, \
	{ "text": "$(left_leg)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3085" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2016" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.right_leg.title", "fallback": "Right Leg: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material.right_leg.description", "fallback": "The block texture of the Dummy's right leg." } } }, \
	{ "text": "$(right_leg)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3086" } }, "\n\n\n", \
	\
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 21" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]