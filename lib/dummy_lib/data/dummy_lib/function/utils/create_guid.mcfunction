## * AydenTFoxx @ 2025-04-06 .. 2025-04-07
## * 
## * Gives an entity a Globally Unique IDentifier (GUID).


# Set target
scoreboard players operation @s c.guid = #dummy_lib_guid c.guid

# Set limbs
execute positioned ~ ~1 ~ as @e[type=#c:technical, tag=dummy_lib.entity.dummy_limb, distance=..2] \
        unless score @s c.guid matches 1.. run scoreboard players operation @s c.guid = #dummy_lib_guid c.guid


# Increase global GUID
scoreboard players add #dummy_lib_guid c.guid 1