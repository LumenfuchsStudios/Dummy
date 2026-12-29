## * AydenTFoxx @ 2025-04-01 .. 2026-12-12
## * 
## * Decrements a given player's Purity score.

## ? Function Arguments:
#? UUID: The UUID of the player to be affected by this function.


# Run command
$function dummy_lib:utils/execute/as_at_player { UUID: $(UUID), command: "function lumenfuchs-dummy:entity/dummy/utils/revoke_purity" }