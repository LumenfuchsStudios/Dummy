## * AydenTFoxx @ 2025-01-11 .. 2027-01-01
## * 
## * Initializes features required for the proper functioning of the datapack.


## # INIT

# Wait until Player is loaded
execute unless entity @n[type=player] run return run schedule function lumenfuchs-dummy:core/load 20t

# Display join message
function lumenfuchs-dummy:core/utils/display_intro

# Initialize tick schedule
schedule function lumenfuchs-dummy:core/tick_2t 2t replace


## # SCOREBOARDS

## Settings (lumenfuchs-dummy)
# A trigger objective for managing the datapack's settings.
scoreboard objectives add lumenfuchs-dummy.settings trigger { "text": "Settings", "color": "aqua", "obfuscated": true }

## Purity (lumenfuchs-dummy)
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
# 11 | 2.1.0
scoreboard players set #lumenfuchs_dummy.target_version c.dummy 11

# Set current version to latest
execute unless score #lumenfuchs_dummy.current_version c.dummy matches 1.. unless data storage lumenfuchs-dummy:flags { first_load: true } \
        run scoreboard players operation #lumenfuchs_dummy.current_version c.dummy = #lumenfuchs_dummy.target_version c.dummy


# Update to latest version
execute unless score #lumenfuchs_dummy.current_version c.dummy = #lumenfuchs_dummy.target_version c.dummy \
        run return run function lumenfuchs-dummy:core/utils/upgrade_version


# Initialize settings
execute unless data storage lumenfuchs-dummy:flags { first_load: true } run function lumenfuchs-dummy:core/load_settings

# Set first load
execute unless data storage lumenfuchs-dummy:flags { first_load: true } run data modify storage lumenfuchs-dummy:flags first_load_true set value true
execute unless data storage lumenfuchs-dummy:flags { first_load: true } run data modify storage lumenfuchs-dummy:flags first_load set value true