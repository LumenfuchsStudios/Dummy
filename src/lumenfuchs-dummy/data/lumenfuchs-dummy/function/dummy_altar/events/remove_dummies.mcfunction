## * AydenTFoxx @ 2025-04-05 .. 2026-12-25
## * 
## * Delivers a SIGKILL to all DummyLib entities in a large radius.

# Happy b-day, Ayden!

# Merry Krismas, y'all!


## INIT

# Display "running" state
execute unless score @s dummy_lib.clock matches 1.. run data modify entity @n[type=block_display, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..1.1] block_state set value { id: "respawn_anchor", properties: { charges: "4" } }

# Set light
execute unless score @s dummy_lib.clock matches 1.. if block ~ ~1 ~ #air run tag @s add lumenfuchs-dummy.dummy_altar.spawn_light
execute unless score @s dummy_lib.clock matches 1.. if block ~ ~1 ~ #air run setblock ~ ~1 ~ light[level=12]

# Display initial feedback
execute unless score @s dummy_lib.clock matches 1.. run playsound block.beacon.power_select block @a[distance=..32] ~ ~0.5 ~ 1 0.8 0.1
execute unless score @s dummy_lib.clock matches 1.. run playsound entity.warden.sonic_charge block @a[distance=..32] ~ ~0.5 ~ 1.5 1 0.2

execute unless score @s dummy_lib.clock matches 1.. run particle explosion ~ ~0.5 ~ 0.0 0.0 0.0 1 1 force


## TICK

# Tick clock
scoreboard players operation @s dummy_lib.clock += #dummy_lib_tick_rate_b dummy_lib.dummy

# Display visual feedback
execute unless score @s dummy_lib.clock matches 60.. run particle enchant ~ ~1.5 ~ 0.1 0.2 0.1 1 12
execute unless score @s dummy_lib.clock matches 60.. run particle portal ~ ~1 ~ 0.1 0.2 0.1 0.8 8

particle white_smoke ~ ~1.5 ~ 0.1 0.2 0.1 0.02 6 force
particle end_rod ~ ~1.5 ~ 0.1 0.2 0.1 0.02 4 force


## END

# Ignore until end
execute unless score @s dummy_lib.clock matches 80.. run return 0


# Grant Purity
execute as @e[type=interaction, tag=dummy_lib.entity, tag=lumenfuchs-dummy.entity.dummy, distance=..512] if predicate dummy_lib:random/50 as @p[distance=..32] run function lumenfuchs-dummy:dummy/utils/add_purity

# Trigger "death" to all DummyLib creatures
execute as @e[type=interaction, tag=dummy_lib.entity, distance=..512] at @s run function dummy_lib:events/death


# Remove light
execute if entity @s[tag=lumenfuchs-dummy.dummy_altar.spawn_light] if block ~ ~1 ~ light run setblock ~ ~1 ~ air
tag @s[tag=lumenfuchs-dummy.dummy_altar.spawn_light] remove lumenfuchs-dummy.dummy_altar.spawn_light

# Display final feedback
playsound entity.wither.death block @a[distance=..32] ~ ~0.5 ~ 1.2 0.8 0.1

particle explosion_emitter ~ ~0.5 ~ 0.0 0.0 0.0 1 1 force
particle large_smoke ~ ~0.5 ~ 0.05 0.05 0.05 0.1 20


# Set cooldown
scoreboard players set @s dummy_lib.dummy 480

# Disable feedback
data modify entity @s response set value false

# Display "deactivated" state
data modify entity @n[type=block_display, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..1.1] block_state set value { id: "respawn_anchor", properties: { charges: "0" } }


# Remove trigger
tag @s remove lumenfuchs-dummy.dummy_altar.remove_dummies

# Reset clock
scoreboard players reset @s dummy_lib.clock
