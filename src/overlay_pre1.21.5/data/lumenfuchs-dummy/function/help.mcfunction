## * AydenTFoxx @ 2025-01-15 .. 2027-01-01
## * 
## * Displays a helpful message for first-time users.


tellraw @s [ "", \
	{ "text": "\" ~~~~~~~~~~~~~~~~~~~~~~~~ \"", "color": "dark_purple" }, "\n\n", \
	{ "translate": "lumenfuchs-dummy.help.1", "fallback": "Hello! Welcome to %s,\n a datapack whose main feature is the titular %s,", "with": [ { "text": "Lumenfuchs' Dummy","color": "yellow", "clickEvent": { "action": "open_url", "value": "https://modrinth.com/datapack/lumenfuchs-dummy" } }, { "text": "Dummy", "bold": true } ] }, "\n", \
	{ "translate": "lumenfuchs-dummy.help.2", "fallback": "an \"entity\" whose main hobby is to stalk you around,\n no matter how, no matter where." }, "\n\n", \
	{ "text": "* ", "color": "gold" }, { "translate": "lumenfuchs-dummy.help.3_a", "fallback": "To test the creature on your own, click %s.", "color": "gray", "with": [ { "translate": "lumenfuchs-dummy.help.click_here", "fallback": "here", "color": "dark_aqua", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.help.3_a_i", "fallback": "Summon Dummy (Requires Cheats!)" } }, "clickEvent": { "action": "suggest_command", "value": "/function lumenfuchs-dummy:entity/dummy/summon" } } ] }, "\n", \
	{ "text": "* ", "color": "gold" }, { "translate": "lumenfuchs-dummy.help.3_b", "fallback": "To see all available settings of this datapack, see %s.", "color": "gray", "with": [ { "translate": "lumenfuchs-dummy.help.click_here", "fallback": "here", "color": "dark_aqua", "hoverEvent": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.help.3_b_i", "fallback": "Open Settings" } }, "clickEvent": { "action": "suggest_command", "value": "/trigger lumenfuchs-dummy.settings" } } ] }, "\n\n", \
	{ "text": "\" ~~~~~~~~~~~~~~~~~~~~~~~~ \"", "color": "dark_purple" } \
]