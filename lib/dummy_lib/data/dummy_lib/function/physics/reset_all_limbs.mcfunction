## * AydenTFoxx @ 2027-01-01
## * 
## * Resets the rotation of all limbs, including torso and head.


# Reset rotation
execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, distance=..3] \
		if function dummy_lib:utils/is_matching_guid run data modify entity @s Rotation[1] set value 0.0f

# Reset score
scoreboard players reset @e[type=item_display, tag=dummy_lib.entity.dummy_limb, distance=..3] c.clock


# Reset arms and legs' mirroring
function dummy_lib:physics/restore_limbs