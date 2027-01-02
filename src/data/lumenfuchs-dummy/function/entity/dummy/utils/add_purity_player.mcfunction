## * AydenTFoxx @ 2025-04-01
## * 
## * Increments a given player's Purity score.

## ? Function Arguments:
#? player: The UUID of the player to be affected by this function.


# Run command
$function dummy_lib:utils/execute/as_at_player { UUID: $(player), command: "function lumenfuchs-dummy:entity/dummy/utils/add_purity" }