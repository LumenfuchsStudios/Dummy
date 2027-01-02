## * AydenTFoxx @ 2025-01-14 .. 2027-01-01
## * 
## * Removes the dummy and its limb entities.


# Display visual feedback
execute if entity @s[type=interaction] run particle poof ~ ~ ~ 0.15 0.3 0.15 0.01 32


# Remove limbs
execute if entity @s[type=interaction] as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, distance=..4] if function dummy_lib:utils/is_matching_guid run function dummy_lib:events/remove


# Reset scores
scoreboard players reset @s

# Remove self
kill @s[type=!player]