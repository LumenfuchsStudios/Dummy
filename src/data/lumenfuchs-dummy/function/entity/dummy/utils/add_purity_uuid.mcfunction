## * AydenTFoxx @ 2025-04-01
## * 
## * Increments a given player's Purity score; Alternative argument for calling as the player themselves.

## ? Function Arguments:
#? UUID: The UUID of the player to be affected by this function.


# Run command
$function dummy_lib:utils/execute/as_at_player { UUID: $(UUID), command: "function lumenfuchs-dummy:entity/dummy/utils/add_purity" }