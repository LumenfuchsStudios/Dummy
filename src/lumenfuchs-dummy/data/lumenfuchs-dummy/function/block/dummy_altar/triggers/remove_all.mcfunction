## * AydenTFoxx @ 2025-04-05 .. 2026-12-24
## * 
## * Sends a signal for the Dummy Altar to remove all mobs around itself, including you.

# B-day again when
# Only after Krismas


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_altar/remove_all

# Ignore if Altar is busy / on cooldown
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] if entity @s[nbt={ response: false }] run return fail


# Set signal tag
tag @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] add lumenfuchs-dummy.dummy_altar.remove_all

# Revoke Purity
function lumenfuchs-dummy:entity/dummy/utils/revoke_purity with entity @s


# Remove item
execute if items entity @s[gamemode=!creative] weapon.mainhand enchanted_book run return run clear @s enchanted_book[custom_data~{ lumenfuchs-dummy.items.dummy_attack: true }] 1
execute if items entity @s[gamemode=!creative] weapon.mainhand enchanted_book run return run clear @s echo_shard[custom_data~{ lumenfuchs-dummy.items.dummy_attack: true }] 1
execute if items entity @s[gamemode=!creative] weapon.mainhand #coals run return run clear @s #coals[custom_data~{ lumenfuchs-dummy.items.dummy_attack: true }] 1