## * AydenTFoxx @ 2025-01-17 .. 2026-12-29
## * 
## * Periodically attempts to spawn the Dummy while the player is in dark areas.


## Ignore if under skylight and spawn_with_player_under_skylight (yea love the name) is disabled.
execute unless data storage lumenfuchs-dummy:flags { dummy: { spawn_with_player_under_skylight: true } } \
		if predicate c:location/can_see_sky \
		run return fail

## Ignore if Purity is enabled and the player has high Purity
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		if entity @s[tag=lumenfuchs-dummy.player.purity] \
		run return fail


# Tick clock
scoreboard players operation @s c.dummy += #dummy_lib_tick_rate_a c.dummy

# Double clock
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		run scoreboard players operation @s[scores={ lumenfuchs-dummy.purity=..-10 }] c.dummy += #dummy_lib_tick_rate_a c.dummy


# Roll for spawning
execute if score @s c.dummy matches 4000..8000 if predicate c:random/10 \
		run function lumenfuchs-dummy:entity/dummy/events/spawn/try_spawning

# Reset clock
scoreboard players reset @s[scores={ c.dummy=8000.. }] c.dummy