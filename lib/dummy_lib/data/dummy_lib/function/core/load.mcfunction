## * AydenTFoxx @ 2025-01-11 .. 2026-12-29
## * 
## * Initializes features required for the proper functioning of the library.


## # SCOREBOARDS

## Health (dummy_lib)
# A dummy objective for storing custom entity health.
scoreboard objectives add dummy_lib.health dummy { "text": "Health", "color": "yellow" }

## Momentum (dummy_lib)
# A meter of how fast an entity currently is. Used for custom movement calculation.
scoreboard objectives add dummy_lib.momentum dummy { "text": "Momentum", "color": "red" }


## DEFAULT VALUES

# Initialize GUID for identifier generation
execute unless score #dummy_lib_guid c.guid matches 1.. \
	run scoreboard players set #dummy_lib_guid c.guid 1

# Initialize custom tick rate
#! DEPRECATED (since: v2.0.2)
execute unless score #dummy_lib_tick_rate_a dummy_lib.dummy matches 1.. \
	run scoreboard players set #dummy_lib_tick_rate_a dummy_lib.dummy 1

#! DEPRECATED (since: v2.0.2)
execute unless score #dummy_lib_tick_rate_b dummy_lib.dummy matches 1.. \
	run scoreboard players set #dummy_lib_tick_rate_b dummy_lib.dummy 2


# Init 2t function
schedule function dummy_lib:core/tick_2t 2t replace


## COMPAT / MISC

# Set Remover Stick data (GOLDARK)
execute unless data storage dummy_lib:data items.goldark.remover_stick \
		run data modify storage dummy_lib:data items.goldark.remover_stick set value "debug_stick[custom_data~{ goldark.items.remover_stick: true }]"

# Set The Cleanser data (DummyLib)
execute unless data storage dummy_lib:data items.dummy_lib.dummy_remover \
		run data modify storage dummy_lib:data items.dummy_lib.dummy_remover set value "stick[custom_data~{ dummy_lib.items.dummy_remover: true }]"