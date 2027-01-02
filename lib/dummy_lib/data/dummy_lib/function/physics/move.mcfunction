## * AydenTFoxx @ 2025-01-14 .. 2026-12-29
## * 
## * Moves the dummy entity and its limbs in the desired direction.

## ? Function Arguments:
#? direction: The relative or absolute direction to move the dummy entity to.


# Teleport limbs
$execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run function dummy_lib:physics/move_limb { direction: "$(direction)" }

# Teleport self
$tp @s $(direction)


# Apply post-move effects
$execute positioned $(direction) run function dummy_lib:physics/after_move