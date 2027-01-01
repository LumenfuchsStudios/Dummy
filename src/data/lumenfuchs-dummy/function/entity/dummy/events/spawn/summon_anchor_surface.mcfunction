## * AydenTFoxx @ 2026-12-29
## * 
## * Creates an "anchor" for spawning the Dummy, then randomly spreads it around the player.
## ! Only works for surface spawns due to limitations with the spreadplayers command.


# Summon marker
summon marker ~ ~ ~ { Tags: [ lumenfuchs-dummy.entity.dummy_spawn ] }

# Teleport marker
spreadplayers ~ ~ 1 32 false @n[type=marker, tag=lumenfuchs-dummy.entity.dummy_spawn, distance=..8]