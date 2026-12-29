## * AydenTFoxx @ 2025-03-04 .. 2026-12-29
## * 
## * "Respawns" the Dummy near a random/nearest player, with the same health it had beforehand.
## * Used whenever the Dummy is stuck and cannot target any player within its staring range.


## Ignore with a chance if prep hasn't fully begun yet
execute unless score @s dummy_lib.dummy matches 20.. if predicate c:random/20 run return fail


# Display Warp indicator
execute unless score @s dummy_lib.dummy matches 200.. run particle soul_fire_flame ~ ~1.2 ~ 0.05 0.05 0.05 0.03 6 force
execute if score @s dummy_lib.dummy matches 200.. run particle portal ~ ~1.2 ~ 0.05 0.25 0.05 0.66 4 force

# Prepare warp
function lumenfuchs-dummy:entity/dummy/events/teleport/_prepare


# Spawn anchor
execute if score @s dummy_lib.dummy matches 200.. as @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity] at @s \
		run function lumenfuchs-dummy:entity/dummy/events/spawn/try_spawning


# Set health of new Dummy
execute if score @s dummy_lib.dummy matches 200.. at @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity] at @n[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn, distance=..32] \
		if block ~ ~ ~ #dummy_lib:transparent if block ~ ~1 ~ #dummy_lib:transparent unless block ~ ~-1 ~ #dummy_lib:transparent \
		run scoreboard players operation @n[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn, distance=..1] dummy_lib.health = @s dummy_lib.health

# Add force-spawn tag
execute if score @s dummy_lib.dummy matches 200.. at @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity] as @n[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn, distance=..32] \
		if score @s dummy_lib.health matches 1.. run tag @s add lumenfuchs-dummy.dummy_spawn.force_spawn


# Remove self
execute if score @s dummy_lib.dummy matches 200.. at @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity] at @n[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn, distance=..32] \
		if entity @n[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn, tag=lumenfuchs-dummy.dummy_spawn.force_spawn, distance=..1] \
		run kill @s