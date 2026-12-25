## * AydenTFoxx @ 2025-01-17 .. 2025-12-24
## * 
## * Periodically attempts to spawn the Dummy while the player is in dark areas.


## Ignore if under skylight and spawn_with_player_under_skylight (yea love the name) is disabled.
execute unless data storage lumenfuchs-dummy:flags { dummy: { spawn_with_player_under_skylight: true } } \
		if predicate dummy_lib:block/is_under_skylight \
		run return fail

## Ignore if Purity is enabled and the player has high Purity
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		if entity @s[tag=lumenfuchs-dummy.player.purity] \
		run return fail


# Tick clock
scoreboard players operation @s dummy_lib.dummy += #dummy_lib_tick_rate_a dummy_lib.dummy

# Double clock
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		run scoreboard players operation @s[scores={ lumenfuchs-dummy.purity=..-10 }] dummy_lib.dummy += #dummy_lib_tick_rate_a dummy_lib.dummy


# Roll for spawning
execute if score @s dummy_lib.dummy matches 4000..8000 if predicate dummy_lib:random/10 \
		run function lumenfuchs-dummy:dummy/events/spawn/try_spawning

# Reset clock
scoreboard players reset @s[scores={ dummy_lib.dummy=8000.. }] dummy_lib.dummy