## * AydenTFoxx @ 2025-04-07 .. 2026-12-24
## * 
## * Sends a signal to the Dummy Altar to remove itself.


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_altar/remove_self

# Ignore if Altar is busy
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] if score @s dummy_lib.clock matches 1.. run return fail


# Remove anchor block
execute at @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] if block ~ ~ ~ barrier run setblock ~ ~ ~ air


# Remove item
execute if items entity @s[gamemode=!creative] weapon.mainhand fire_charge run return run clear @s fire_charge 1
execute if items entity @s[gamemode=!creative] weapon.mainhand blaze_powder run return run clear @s blaze_powder 1
execute if items entity @s[gamemode=!creative] weapon.mainhand blaze_rod run return run clear @s blaze_rod 1