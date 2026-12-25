## * AydenTFoxx @ 2025-01-15 .. 2025-12-24
## * 
## * Ticks all code from this datapack at a custom rate.


## FUNCTION MANAGEMENT

# Tick clock
scoreboard players add #lumenfuchs_tick_a dummy_lib.dummy 1
scoreboard players add #lumenfuchs_tick_b dummy_lib.dummy 1


# Update dummy entities
execute if score #lumenfuchs_tick_a dummy_lib.dummy = #dummy_lib_tick_rate_a dummy_lib.dummy as @e[type=interaction, tag=lumenfuchs-dummy.entity.dummy] at @s run function lumenfuchs-dummy:dummy/update_a with storage lumenfuchs-dummy:flags dummy
execute if score #lumenfuchs_tick_b dummy_lib.dummy = #dummy_lib_tick_rate_b dummy_lib.dummy as @e[type=interaction, tag=lumenfuchs-dummy.entity.dummy, tag=!dummy_lib.dummy.is_dead] at @s if loaded ~ ~ ~ run function lumenfuchs-dummy:dummy/update_b with storage lumenfuchs-dummy:flags dummy

execute if score #lumenfuchs_tick_a dummy_lib.dummy = #dummy_lib_tick_rate_a dummy_lib.dummy as @e[type=interaction, tag=lumenfuchs-dummy.entity.seeker] at @s run function lumenfuchs-dummy:seeker/update_a with storage lumenfuchs-dummy:flags dummy
execute if score #lumenfuchs_tick_b dummy_lib.dummy = #dummy_lib_tick_rate_b dummy_lib.dummy as @e[type=interaction, tag=lumenfuchs-dummy.entity.seeker, tag=!dummy_lib.dummy.is_dead] at @s if loaded ~ ~ ~ run function lumenfuchs-dummy:seeker/update_b with storage lumenfuchs-dummy:flags dummy

# Update Dummy Altar
execute if score #lumenfuchs_tick_b dummy_lib.dummy = #dummy_lib_tick_rate_b dummy_lib.dummy as @e[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar] at @s if loaded ~ ~ ~ run function lumenfuchs-dummy:dummy_altar/update
execute if score #lumenfuchs_tick_b dummy_lib.dummy = #dummy_lib_tick_rate_b dummy_lib.dummy as @e[type=block_display, tag=lumenfuchs-dummy.entity.dummy_altar] at @s if loaded ~ ~ ~ unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..1] run function lumenfuchs-dummy:dummy_altar/utils/remove_self

# Reset clock
execute if score #lumenfuchs_tick_a dummy_lib.dummy >= #dummy_lib_tick_rate_a dummy_lib.dummy run scoreboard players set #lumenfuchs_tick_a dummy_lib.dummy 0
execute if score #lumenfuchs_tick_b dummy_lib.dummy >= #dummy_lib_tick_rate_b dummy_lib.dummy run scoreboard players set #lumenfuchs_tick_b dummy_lib.dummy 0


## SETTINGS TRIGGER

# Evaluate settings trigger
execute as @a[scores={ lumenfuchs-dummy.settings=1.. }] run function lumenfuchs-dummy:settings/_trigger


## DUMMY SPAWNING

# Tick spawning timer when in poorly lit areas
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } \
		unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy, distance=0..] \
		as @a[gamemode=!spectator] at @s \
		if predicate dummy_lib:block/light/low \
		run function lumenfuchs-dummy:dummy/events/spawn/tick_spawning

# Attempt spawning
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } as @e[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn] at @s \
		run function lumenfuchs-dummy:dummy/events/spawn/test_anchor


# Remove score when outside valid areas
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy] \
		as @a[gamemode=!spectator, scores={ dummy_lib.dummy=1.. }, predicate=!dummy_lib:block/light/low] at @s run scoreboard players remove @s dummy_lib.dummy 1

execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } run scoreboard players reset @a[gamemode=!spectator, scores={ dummy_lib.dummy=..0 }] dummy_lib.dummy


## DUMMY SUMMONING (EGG)

# Replace vessel with Dummy
execute as @e[type=marker, tag=lumenfuchs-dummy.dummy.vessel] at @s positioned ~-0.5 ~ ~-0.5 run function lumenfuchs-dummy:dummy/events/summon_egg

# Replace vessel with Seeker
execute as @e[type=marker, tag=lumenfuchs-dummy.seeker.vessel] at @s positioned ~-0.5 ~ ~-0.5 run function lumenfuchs-dummy:seeker/events/summon_egg

# Replace vessel with Dummy Altar
execute as @e[type=marker, tag=lumenfuchs-dummy.dummy_altar.vessel] at @s run function lumenfuchs-dummy:dummy_altar/summon