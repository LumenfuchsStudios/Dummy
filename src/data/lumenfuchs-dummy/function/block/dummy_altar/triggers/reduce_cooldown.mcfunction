## * AydenTFoxx @ 2025-04-05 .. 2026-12-25
## * 
## * Lowers the Dummy Altar's ability cooldown.

# Does not impact one's usual rate of birthdays (or Krismas)

# KRISMAS HOTFIX


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_altar/reduce_cooldown

# Ignore if not on cooldown
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] at @s unless score @s c.dummy matches 1.. run return fail


# Display audiovisual feedback
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] at @s \
        run particle end_rod ~ ~1 ~ 0.05 0.05 0.05 0.08 8

execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] at @s \
        run playsound block.respawn_anchor.charge block @a[distance=..16] ~ ~0.5 ~ 0.8 0.8 0.1

# Reduce cooldown
execute if items entity @s weapon.mainhand glowstone \
        as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] \
        run scoreboard players remove @s c.dummy 200

execute if items entity @s weapon.mainhand glowstone_dust \
        as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] \
        run scoreboard players remove @s c.dummy 50

execute if items entity @s weapon.mainhand sugar \
        as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] \
        run scoreboard players remove @s c.dummy 25


# Swing player's arm
function lumenfuchs-dummy:block/dummy_altar/triggers/swing_arm

# Remove item
execute if items entity @s[gamemode=!creative] weapon.mainhand glowstone_dust run return run clear @s glowstone_dust 1
execute if items entity @s[gamemode=!creative] weapon.mainhand glowstone run return run clear @s glowstone_dust 1
execute if items entity @s[gamemode=!creative] weapon.mainhand sugar run return run clear @s sugar 1