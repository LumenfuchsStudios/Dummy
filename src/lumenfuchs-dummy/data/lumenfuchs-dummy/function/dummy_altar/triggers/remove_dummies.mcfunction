## * AydenTFoxx @ 2025-04-05  .. 2026-12-24
## * 
## * Sends a signal to the Dummy Altar to remove all DummyLib entities nearby.

# Not Enough B-Days
# Not Enough Krismas


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_altar/remove_dummies

# Ignore if Altar is busy / on cooldown
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] if entity @s[nbt={ response: false }] run return fail


# Set signal tag
tag @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] add lumenfuchs-dummy.dummy_altar.remove_dummies

# Grant Purity
execute if predicate dummy_lib:random/50 run function lumenfuchs-dummy:dummy/utils/add_purity_uuid with entity @s


# Remove item
execute if items entity @s[gamemode=!creative] weapon.mainhand stick run return run clear @s stick[custom_data~{ dummy_lib.items.dummy_remover: true }] 1
execute if items entity @s[gamemode=!creative] weapon.mainhand debug_stick run return run clear @s debug_stick[custom_data~{ dummy_lib.items.dummy_remover: true }] 1