## * AydenTFoxx @ 2026-12-31
## * 
## * Moves the dummy entity and its limbs in the desired direction.

## ? Function Arguments:
#? origin: The origin position to calculate direction from.
#? direction: The relative or absolute direction to move the dummy entity to.


# Move self
$execute positioned $(origin) run function dummy_lib:physics/move { direction: "$(direction)" }