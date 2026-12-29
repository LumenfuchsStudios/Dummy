## * AydenTFoxx @ 2025-01-11 .. 2026-12-29
## * 
## * Initializes features required for the proper functioning of the datapack.


## # INIT

# Wait until Player is loaded
execute unless entity @n[type=player] run return run schedule function lumenfuchs-dummy:core/load 20t

# Display join message
execute unless data storage lumenfuchs-dummy:flags { first_load_true: true } run tellraw @a { "translate": "lumenfuchs-dummy.intro.init", "fallback": "%s has joined the world.", "color": "yellow", "with": [ { "translate": "advancements.lumenfuchs-dummy.the_dummy.title", "fallback": "The Dummy", "color": "black" } ], "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.intro.init.info", "fallback": "First time here? Try running %s for a start!", "with": [ { "text": "/function lumenfuchs-dummy:help", "color": "yellow" } ] } }, "click_event": { "action": "suggest_command", "command": "/trigger lumenfuchs-dummy.settings set 200" } }

execute if data storage lumenfuchs-dummy:flags { first_load_true: true } unless data storage lumenfuchs-dummy:flags { first_load: true } run tellraw @a { "translate": "lumenfuchs-dummy.intro.reload", "fallback": "Hello again.", "color": "yellow", "hover_event": { "action": "show_text", "value": { "translate": "lumenfuchs-dummy.intro.reload.info", "fallback": "Your datapack got updated! Click here for a list of latest changes." } }, "click_event": { "action": "open_url", "url": "https://github.com/LumenfuchsStudios/Dummy/blob/main/CHANGELOG.md" } }

# Initialize tick schedule
schedule function lumenfuchs-dummy:core/tick_2t 2t replace


## # SCOREBOARDS

## Settings (lumenfuchs)
# A trigger objective for managing the datapack's settings.
scoreboard objectives add lumenfuchs-dummy.settings trigger { "text": "Settings", "color": "aqua", "obfuscated": true }

## Purity (lumenfuchs)
# A dummy objective influenced by the player's actions towards the Dummy.
# On high enough levels, the Dummy ceases to spawn naturally near this player.
scoreboard objectives add lumenfuchs-dummy.purity dummy { "text": "Purity", "color": "yellow", "bold": true, "obfuscated": true }


## DEFAULT VALUES

# Enable Settings trigger for all players
scoreboard players enable @a lumenfuchs-dummy.settings


## # FLAGS

# Set datapack latest version
# 1 | 1.0.0
# 2 | 1.1.0
# 3 | 1.1.1
# 4 | 1.2.0
# 5 | 1.2.1 - 1.2.2
# 6 | 1.3.0 - 1.3.1
# 7 | 1.4.0
# 8 | 1.5.0 - 1.5.1
# 9 | 1.6.0
# 10 | 2.0.0 - 2.0.1
# 11 | 2.0.2
scoreboard players set #lumenfuchs_dummy.target_version dummy_lib.dummy 10

# Set current version to latest
execute unless score #lumenfuchs_dummy.current_version dummy_lib.dummy matches 1.. unless data storage lumenfuchs-dummy:flags { first_load: true } \
        run scoreboard players operation #lumenfuchs_dummy.current_version dummy_lib.dummy = #lumenfuchs_dummy.target_version dummy_lib.dummy


# Update to latest version
execute unless score #lumenfuchs_dummy.current_version dummy_lib.dummy = #lumenfuchs_dummy.target_version dummy_lib.dummy \
        run return run function lumenfuchs-dummy:core/utils/upgrade_version


# Initialize settings
execute unless data storage lumenfuchs-dummy:flags { first_load: true } run function lumenfuchs-dummy:core/load_settings

# Set first load
execute unless data storage lumenfuchs-dummy:flags { first_load: true } run data modify storage lumenfuchs-dummy:flags first_load_true set value true
execute unless data storage lumenfuchs-dummy:flags { first_load: true } run data modify storage lumenfuchs-dummy:flags first_load set value true