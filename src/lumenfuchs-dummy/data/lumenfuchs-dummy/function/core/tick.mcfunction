## * AydenTFoxx @ 2025-01-15 .. 2025-04-06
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

# Display settings messages
execute as @a[scores={ lumenfuchs-dummy.settings=1 }] run function lumenfuchs-dummy:settings/_menu
execute as @a[scores={ lumenfuchs-dummy.settings=2 }] run function lumenfuchs-dummy:settings/_menu/appearance with storage lumenfuchs-dummy:flags dummy

execute as @a[scores={ lumenfuchs-dummy.settings=21 }] run function lumenfuchs-dummy:settings/_menu/appearance_i with storage lumenfuchs-dummy:flags dummy.material
execute as @a[scores={ lumenfuchs-dummy.settings=22 }] run function lumenfuchs-dummy:settings/_menu/appearance_ii with storage lumenfuchs-dummy:flags dummy.material_hurt

execute as @a[scores={ lumenfuchs-dummy.settings=3 }] run function lumenfuchs-dummy:settings/_menu/ambience with storage lumenfuchs-dummy:flags dummy
execute as @a[scores={ lumenfuchs-dummy.settings=4 }] run function lumenfuchs-dummy:settings/_menu/behavior with storage lumenfuchs-dummy:flags dummy
execute as @a[scores={ lumenfuchs-dummy.settings=5 }] run function lumenfuchs-dummy:settings/_menu/misc with storage lumenfuchs-dummy:flags dummy

# Display help message
execute as @a[scores={ lumenfuchs-dummy.settings=200 }] run function lumenfuchs-dummy:help


# Modify settings...
execute as @a[scores={ lumenfuchs-dummy.settings=200.. }] run function lumenfuchs-dummy:settings/_actions


# Reset trigger
scoreboard players enable @a[scores={ lumenfuchs-dummy.settings=1.. }] lumenfuchs-dummy.settings
scoreboard players set @a[scores={ lumenfuchs-dummy.settings=1.. }] lumenfuchs-dummy.settings 0


## DUMMY SPAWNING

# Tick spawning timer when in poorly lit areas
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy] \
		as @a[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity] at @s if predicate dummy_lib:block/light/low unless predicate dummy_lib:block/is_under_skylight \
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