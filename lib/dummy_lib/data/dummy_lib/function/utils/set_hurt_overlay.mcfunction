## * AydenTFoxx @ 2025-01-31 .. 2026-12-29
## * 
## * Sets all limb's color to the configured "hurt overlay".
## ? Limbs tagged with `dummy_lib.force_material` are ignored by this function.


# Head
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.head, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material_hurt.head

# Torso
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.torso, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material_hurt.torso


# Left Arm
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.l_arm, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material_hurt.left_arm

# Right Arm
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.r_arm, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material_hurt.right_arm


# Left Leg
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.l_leg, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material_hurt.left_leg

# Right Leg
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.r_leg, tag=!dummy_lib.force_material, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s item.id set string storage dummy_lib:config dummy.material_hurt.right_leg