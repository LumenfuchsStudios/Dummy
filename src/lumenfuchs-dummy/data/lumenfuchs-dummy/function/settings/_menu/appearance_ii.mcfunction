## * AydenTFoxx @ 2025-01-31 .. 2025-04-01
## * 
## * Manages the Dummy's hurt overlay's materials.


$tellraw @s [ "", \
	{ "text": "--------------------------", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2021" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.head.title", "fallback": "Head: ", "color": "gray", "hover_event": { "action": "show_text", "value": [{ "translate": "lumenfuchs-dummy.setting.material_hurt.head.description", "fallback": "The block texture of the Dummy's head when hurt." }, "\n", { "translate": "lumenfuchs-dummy.setting.material.head.additions", "fallback": "The Seeker's worn Pumpkin is unaffected by this setting.", "color": "gray" }] } }, \
	{ "text": "$(head)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3091" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2022" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.torso.title", "fallback": "Torso: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material_hurt.torso.description", "fallback": "The block texture of the Dummy's torso when hurt." } } }, \
	{ "text": "$(torso)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3092" } }, "\n\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2023" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.left_arm.title", "fallback": "Left Arm: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material_hurt.left_arm.description", "fallback": "The block texture of the Dummy's left arm when hurt." } } }, \
	{ "text": "$(left_arm)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3093" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2024" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.right_arm.title", "fallback": "Right Arm: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material_hurt.right_arm.description", "fallback": "The block texture of the Dummy's right arm when hurt." } } }, \
	{ "text": "$(right_arm)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3094" } }, "\n\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2025" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.left_leg.title", "fallback": "Left Leg: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material_hurt.left_leg.description", "fallback": "The block texture of the Dummy's left leg when hurt." } } }, \
	{ "text": "$(left_leg)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3095" } }, "\n\n", \
	\
	{ "text": "[<] " , "color": "red", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_reset", "fallback": "Reset to default?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2026" } }, \
	{ "translate": "lumenfuchs-dummy.setting.material.right_leg.title", "fallback": "Right Leg: ", "color": "gray", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.setting.material_hurt.right_leg.description", "fallback": "The block texture of the Dummy's right leg when hurt." } } }, \
	{ "text": "$(right_leg)", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.option_edit", "fallback": "Change setting?" } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3096" } }, "\n\n\n", \
	\
	{ "translate": "lumenfuchs-dummy.settings.menu_return", "fallback": "<-- Return", "color": "gold", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2" } }, \
	{ "text": "  |  ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_refresh", "fallback": "Refresh", "color": "dark_purple", "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 22" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]