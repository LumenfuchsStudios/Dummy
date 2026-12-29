## * AydenTFoxx @ 2025-01-27 .. 2026-12-29
## * 
## * Displays extra particles and removes bonus health
## * when a dummy entity is hit by the Cleanser.


# Ignore if invulnerable
execute if entity @s[tag=dummy_lib.dummy.is_hurt] run return run data remove entity @s attack

# Ignore if dead
execute if entity @s[tag=dummy_lib.dummy.is_dead] run return fail


# Display audiovisual feedback
playsound entity.wither.hurt hostile @a[distance=..32] ~ ~ ~ 0.8 0.5 0.1

particle gust ~ ~1 ~ 0.0 0.0 0.0 1 1
particle flame ~ ~1 ~ 0.2 0.4 0.2 0.05 24


# Remove health
scoreboard players remove @s dummy_lib.health 3


# Ignore if an existing hurt state is found
execute if data entity @s attack run return fail

# Init hurt state
data modify storage dummy_lib:temp attack set value {}
data modify storage dummy_lib:temp attack.player set from entity @p UUID
data modify storage dummy_lib:temp attack.timestamp set value 0

data modify entity @s attack set from storage dummy_lib:temp attack

data remove storage dummy_lib:temp attack