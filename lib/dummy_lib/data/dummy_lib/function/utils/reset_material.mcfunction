## * AydenTFoxx @ 2025-01-15 .. 2026-12-29
## * 
## * Resets all limbs' materials to their respective configured setting.
## ? Limbs tagged with `dummy_lib.force_material` are ignored by this function.


# Head
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.head, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material.head

# Torso
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.torso, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material.torso


# Left Arm
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.l_arm, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material.left_arm

# Right Arm
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.r_arm, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material.right_arm


# Left Leg
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.l_leg, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material.left_leg

# Right Leg
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.r_leg, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material.right_leg