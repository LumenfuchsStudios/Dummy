## * AydenTFoxx @ 2025-04-05 .. 2026-12-24
## * 
## * Sends a signal for the Dummy Altar to paralyze all DummyLib creatures in a large radius.

# There be birthdays.
# There be Krismas.


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_altar/seal_dummies

# Ignore if Altar is busy / on cooldown
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] if entity @s[nbt={ response: false }] run return fail


# Send signal tag
tag @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] add lumenfuchs-dummy.dummy_altar.seal_dummies

# Grant Purity
execute if predicate dummy_lib:random/20 run function lumenfuchs-dummy:dummy/utils/add_purity_uuid with entity @s


# Remove item
execute if items entity @s[gamemode=!creative] weapon.mainhand redstone run return run clear @s redstone 1
execute if items entity @s[gamemode=!creative] weapon.mainhand redstone_torch run return run clear @s redstone_torch 1