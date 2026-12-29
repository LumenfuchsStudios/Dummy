## * AydenTFoxx @ 2025-01-15 .. 2026-12-29
## * 
## * Ticks all code from this datapack at a fixed rate.


## DUMMY MANAGEMENT

# Update dummy entities
execute as @e[type=interaction, tag=lumenfuchs-dummy.entity.dummy] at @s run function lumenfuchs-dummy:entity/dummy/update_a
execute as @e[type=interaction, tag=lumenfuchs-dummy.entity.seeker] at @s run function lumenfuchs-dummy:entity/seeker/update_a


## SETTINGS TRIGGER

# Evaluate settings trigger
execute as @a[scores={ lumenfuchs-dummy.settings=1.. }] run function lumenfuchs-dummy:settings/_trigger


## DUMMY SPAWNING

# Tick spawning timer when in poorly lit areas
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } \
		unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy, distance=0..] \
		as @a[gamemode=!spectator] at @s \
		if predicate dummy_lib:block/light/low \
		run function lumenfuchs-dummy:entity/dummy/events/spawn/tick_spawning

# Attempt spawning
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } as @e[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn] at @s \
		run function lumenfuchs-dummy:entity/dummy/events/spawn/test_anchor


# Remove score when outside valid areas
execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy] \
		as @a[gamemode=!spectator, scores={ c.dummy=1.. }, predicate=!dummy_lib:block/light/low] at @s run scoreboard players remove @s dummy_lib.dummy 1

execute if data storage lumenfuchs-dummy:flags { dummy: { natural_spawning: true } } run scoreboard players reset @a[gamemode=!spectator, scores={ c.dummy=..0 }] dummy_lib.dummy


## DUMMY SUMMONING (EGG)

# Replace vessel with Dummy
execute as @e[type=marker, tag=lumenfuchs-dummy.dummy.vessel] at @s positioned ~-0.5 ~ ~-0.5 run function lumenfuchs-dummy:entity/dummy/events/summon_egg

# Replace vessel with Seeker
execute as @e[type=marker, tag=lumenfuchs-dummy.seeker.vessel] at @s positioned ~-0.5 ~ ~-0.5 run function lumenfuchs-dummy:entity/seeker/events/summon_egg

# Replace vessel with Dummy Altar
execute as @e[type=marker, tag=lumenfuchs-dummy.dummy_altar.vessel] at @s run function lumenfuchs-dummy:block/dummy_altar/summon