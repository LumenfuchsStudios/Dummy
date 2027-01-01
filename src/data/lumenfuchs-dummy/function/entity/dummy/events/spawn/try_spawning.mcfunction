## * AydenTFoxx @ 2025-03-04 .. 2026-12-29
## * 
## * Rolls a random coordinate around the player, then attempts to spawn the Dummy there.


# Run faster code route if player is under skylight
execute if data storage lumenfuchs-dummy:flags { dummy: { spawn_with_player_under_skylight: true } } \
        if predicate c:location/can_see_sky \
        if predicate c:random/50 \
        run return run function lumenfuchs-dummy:entity/dummy/events/spawn/summon_anchor_surface


# Roll random coordinates
function lumenfuchs-dummy:entity/dummy/events/spawn/roll_random_pos

# Attempt spawning
function lumenfuchs-dummy:entity/dummy/events/spawn/summon_anchor with storage lumenfuchs-dummy:flags dummy.spawn_pos

# Reset position storage
data remove storage lumenfuchs-dummy:flags dummy.spawn_pos