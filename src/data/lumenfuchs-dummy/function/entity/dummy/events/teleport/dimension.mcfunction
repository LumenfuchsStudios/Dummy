## * AydenTFoxx @ 2025-03-02 .. 2027-01-01
## * 
## * Tunnels through all non-unbreakable terrain until the Dummy hits the Void.
## * Used whenever the Dummy is stuck in a dimension where no other player is present.


## Ignore if Spectator Player is nearby (Override with debug_mode flag)
execute unless data storage lumenfuchs-dummy:flags { debug_mode: true } if entity @p[gamemode=spectator, distance=..128] run return fail

## Ignore with a chance if prep hasn't fully begun yet
execute unless score @s c.dummy matches 20.. if predicate c:random/50 run return fail


# Display Warp indicator
particle enchant ~ ~1.5 ~ 0.1 0.1 0.1 1 8 force

# Prepare ability
function lumenfuchs-dummy:entity/dummy/events/teleport/_prepare


# Rotate self
tp @s ~ ~ ~ ~15 ~


# Display (initial) audiovisual feedback
execute if score @s c.dummy matches 180 run particle explosion_emitter ~ ~1 ~ 0.0 0.0 0.0 1 4
execute if score @s c.dummy matches 180 run particle end_rod ~ ~1 ~ 0.0 0.0 0.0 0.1 24

execute if score @s c.dummy matches 180 run playsound entity.wither.death master @a[distance=..32] ~ ~ ~ 2 0.7 0.5


# Set natural spawning trigger to random player
execute if score @s c.dummy matches 180 \
		as @r[tag=!lumenfuchs-dummy.player.purity] \
		unless score @s c.dummy matches 4000.. \
		run scoreboard players set @s c.dummy 4000


# Build Shrine at initial position
execute if score @s c.dummy matches 180 if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } unless block ~1 ~ ~ #blocks_motion run setblock ~1 ~ ~ soul_torch destroy
execute if score @s c.dummy matches 180 if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } unless block ~-1 ~ ~ #blocks_motion run setblock ~-1 ~ ~ soul_torch destroy
execute if score @s c.dummy matches 180 if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } unless block ~ ~ ~1 #blocks_motion run setblock ~ ~ ~1 soul_torch destroy
execute if score @s c.dummy matches 180 if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } unless block ~ ~ ~-1 #blocks_motion run setblock ~ ~ ~-1 soul_torch destroy
execute if score @s c.dummy matches 180 if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } unless block ~ ~-1 ~ #dragon_immune run setblock ~ ~-1 ~ tinted_glass destroy


# Dig through blocks (breakable: non Dragon-immune)
# If dummy.griefing is set to false, this has the same behavior as for unbreakables.
execute if score @s c.dummy matches 180.. unless block ~ ~-1 ~ #dragon_immune run particle soul_fire_flame ^ ^ ^0.5 0.1 0.1 0.1 0.01 2 force
execute if score @s c.dummy matches 180.. unless block ~ ~-1 ~ #dragon_immune run particle soul_fire_flame ^ ^ ^-0.5 0.1 0.1 0.1 0.01 2 force

execute if score @s c.dummy matches 180.. if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } \
		unless block ~ ~-1 ~ #dragon_immune unless block ~ ~-1 ~ tinted_glass run setblock ~ ~-1 ~ air destroy


# Phase through blocks (unbreakable: Dragon-immune)
execute if score @s c.dummy matches 180.. run function dummy_lib:physics/move { direction: "~ ~-0.5 ~" }