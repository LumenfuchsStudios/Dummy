## * AydenTFoxx @ 2025-01-15 .. 2026-12-24
## * 
## * Display the main settings panel.


# Intro
execute unless data storage lumenfuchs-dummy:flags first_load_settings run tellraw @s [ { "translate": "lumenfuchs-dummy.settings.menu_intro.i", "fallback": "--> %s presents...", "color": "aqua", "with": [ { "text": "Lumenfuchs Studios", "color": "yellow", "bold": true, "click_event": { "action": "open_url", "url": "https://github.com/LumenfuchsStudios" } } ] }, "\n", { "translate": "lumenfuchs-dummy.settings.menu_intro.ii", "fallback": "    [ %s ]\n", "color": "black", "with": [ { "text": "The Dummy", "color": "black", "obfuscated": true } ] } ]
execute unless data storage lumenfuchs-dummy:flags first_load_settings run data modify storage lumenfuchs-dummy:flags first_load_settings set value true

# Menu
tellraw @s [ "", \
	{ "text": "----+{ ", "color": "dark_gray" }, \
	{ "translate": "lumenfuchs-dummy.settings.menu_title", "fallback": "Settings: ", "color": "gray" }, \
	{ "text": "Dummy", "color": "gold" }, \
	{ "text": " }+----", "color": "dark_gray" }, "\n\n", \
	\
	{ "text": "* ", "color": "dark_purple" }, \
	{ "translate": "lumenfuchs-dummy.settings.category_appearance.title", "fallback": "Appearance...", "color": "blue", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.category_appearance.description", "fallback": "Change how the Dummy is rendered." } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 2" } }, "\n\n", \
	\
	{ "text": "* ", "color": "dark_purple" }, \
	{ "translate": "lumenfuchs-dummy.settings.category_ambience.title", "fallback": "Ambience...", "color": "blue", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.category_ambience.description", "fallback": "Change the Dummy's ambient effects." } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 3" } }, "\n", \
	\
	{ "text": "* ", "color": "dark_purple" }, \
	{ "translate": "lumenfuchs-dummy.settings.category_behavior.title", "fallback": "Behavior...", "color": "blue", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.category_behavior.description", "fallback": "Change the Dummy's behaviors." } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 4" } }, "\n", \
	\
	{ "text": "* ", "color": "dark_purple" }, \
	{ "translate": "lumenfuchs-dummy.settings.category_spawning.title", "fallback": "Spawning...", "color": "blue", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.category_behavior.description", "fallback": "Change the Dummy's spawning rules." } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 6" } }, "\n\n", \
	\
	{ "text": "* ", "color": "dark_purple" }, \
	{ "translate": "lumenfuchs-dummy.settings.category_misc.title", "fallback": "Misc...", "color": "blue", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.settings.category_misc.description", "fallback": "Extra settings and storage management." } }, "click_event": { "action": "run_command", "command": "/trigger lumenfuchs-dummy.settings set 5" } }, "\n\n", \
	\
	{ "text": "--------------------------", "color": "dark_gray" } \
]