# Display visual feedback
execute anchored eyes run particle flame ^ ^ ^1 0.1 0.2 0.1 0.025 8

# Ignore if attack wasn't ready enough
execute unless score @s c.clock matches 120.. run return fail


# Display audiovisual feedback
particle explosion ~ ~1 ~ 0.0 0.0 0.0 1 1

playsound entity.warden.sonic_boom master @a[distance=..24] ~ ~ ~ 1 0.2 0.1
playsound ambient.soul_sand_valley.mood master @a[distance=..24] ~ ~ ~ 1 1.2 0.2


# Remove extra health
scoreboard players remove @s dummy_lib.health 1


# Prepare data
data modify storage dummy_lib:temp hurt.UUID set from entity @s attack.player
data modify storage dummy_lib:temp hurt.item set string storage dummy_lib:data items.dummy_lib.dummy_remover
data modify storage dummy_lib:temp hurt.command set value "scoreboard players remove @s dummy_lib.health 3"

# QUADRUPLE damage if the Cleanser was used
function dummy_lib:utils/execute/if_items_player with storage dummy_lib:temp hurt

# Remove data
data remove storage dummy_lib:temp hurt