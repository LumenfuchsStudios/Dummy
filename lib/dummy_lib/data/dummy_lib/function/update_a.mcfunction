## * AydenTFoxx @ 2025-01-16 .. 2026-12-27
## * 
## * Updates the dummy with entity-like physics and behavior.

## ? Function Arguments:
#? storage: The namespaced storage to read the datapack's settings from.


## # PHYSICS

# Apply gravity
execute if block ~ ~-0.1 ~ #dummy_lib:transparent unless block ~ ~ ~ water run function dummy_lib:physics/accelerate
execute if block ~ ~-0.1 ~ #dummy_lib:transparent if block ~ ~ ~ water run function dummy_lib:physics/accelerate_underwater

execute if score @s dummy_lib.momentum matches -200..200 unless block ~ ~ ~ water run function dummy_lib:physics/accelerate
execute if score @s dummy_lib.momentum matches -100..100 if block ~ ~ ~ water run function dummy_lib:physics/accelerate_underwater

# Apply upwards momentum (Slime Block)
execute if block ~ ~ ~ slime_block if block ~ ~-1 ~ piston[extended=true,facing=up] run scoreboard players set @s dummy_lib.momentum -32


# Raise from ground
execute unless block ~ ~ ~ #dummy_lib:transparent unless block ~ ~ ~ #dummy_lib:cannot_raise_from_ground run function dummy_lib:physics/move { direction: "~ ~0.1 ~" }

# Reset gravity
execute unless block ~ ~-0.1 ~ #dummy_lib:transparent \
        unless block ~ ~ ~ #dummy_lib:cannot_raise_from_ground \
        run scoreboard players reset @s dummy_lib.momentum

## Ignore if dead
execute if entity @s[tag=dummy_lib.dummy.is_dead] run return run function dummy_lib:events/death


## # BEHAVIOR

## Damage

# Return to Void
execute if entity @s[y=-64, dy=0] run return run tag @s add dummy_lib.dummy.is_dead


# Simulate damage
execute if data entity @s attack run function dummy_lib:events/hurt with storage dummy_lib:config dummy.material

execute if entity @s[tag=dummy_lib.dummy.is_hurt] run function dummy_lib:events/utils/update_hurt