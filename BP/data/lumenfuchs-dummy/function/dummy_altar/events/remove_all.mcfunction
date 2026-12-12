## * AydenTFoxx @ 2025-04-05 .. 2025-04-09
## * 
## * Deals a large amount of damage to all creatures near the Dummy Altar itself.

# Emotional damage: b-day nearly over


## INIT

# Display "running" state
execute unless score @s dummy_lib.clock matches 1.. run data modify entity @n[type=block_display, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..1.1] block_state set value { id: "respawn_anchor", properties: { charges: "4" } }

# Set light
execute unless score @s dummy_lib.clock matches 1.. if block ~ ~1 ~ #air run tag @s add lumenfuchs-dummy.dummy_altar.spawn_light
execute unless score @s dummy_lib.clock matches 1.. if block ~ ~1 ~ #air run setblock ~ ~1 ~ light[level=15]

# Display initial feedback
execute unless score @s dummy_lib.clock matches 1.. run playsound block.beacon.power_select block @a[distance=..32] ~ ~0.5 ~ 1 1.2 0.1
execute unless score @s dummy_lib.clock matches 1.. run playsound entity.warden.sonic_charge block @a[distance=..32] ~ ~0.5 ~ 2 0.5 0.3

execute unless score @s dummy_lib.clock matches 1.. run particle gust ~ ~0.5 ~ 0.0 0.0 0.0 1 1 force


## TICK

# Tick clock
scoreboard players operation @s dummy_lib.clock += #dummy_lib_tick_rate_b dummy_lib.dummy

# Display visual feedback
execute unless score @s dummy_lib.clock matches 60.. run particle portal ~ ~1.2 ~ 0.1 0.2 0.1 1 12
execute unless score @s dummy_lib.clock matches 60.. run particle smoke ~ ~1 ~ 0.1 0.2 0.1 0.05 8

particle large_smoke ~ ~1.5 ~ 0.1 0.2 0.1 0.02 6 force
particle enchanted_hit ~ ~1.3 ~ 0.1 0.2 0.1 0.1 4 force


## END

# Ignore until end
execute unless score @s dummy_lib.clock matches 80.. run return 0


# No mercy shall be given (or some mercy ig)
execute as @e[type=!#dummy_lib:technical, type=!player, distance=1..32] run damage @s 100 bad_respawn_point
execute as @a[distance=1..16] run damage @s 20 bad_respawn_point

# Trigger death event for Dummies
execute as @e[type=interaction, tag=dummy_lib.entity, distance=..32] at @s run function dummy_lib:events/death


# Remove light
execute if entity @s[tag=lumenfuchs-dummy.dummy_altar.spawn_light] if block ~ ~1 ~ light run setblock ~ ~1 ~ air
tag @s[tag=lumenfuchs-dummy.dummy_altar.spawn_light] remove lumenfuchs-dummy.dummy_altar.spawn_light

# Display final feedback
playsound entity.warden.sonic_boom block @a[distance=..32] ~ ~0.5 ~ 1.5 1.2 0.2
particle explosion_emitter ~ ~0.5 ~ 0.0 0.0 0.0 1 1 force

# Summon Lightning for dramatic effect
summon lightning_bolt ~ ~1 ~


# Set cooldown
scoreboard players set @s dummy_lib.dummy 720

# Disable feedback
data modify entity @s response set value false

# Display "deactivated" state
data modify entity @n[type=block_display, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..1.1] block_state set value { id: "respawn_anchor", properties: { charges: "0" } }


# Remove trigger
tag @s remove lumenfuchs-dummy.dummy_altar.remove_all

# Reset clock
scoreboard players reset @s dummy_lib.clock