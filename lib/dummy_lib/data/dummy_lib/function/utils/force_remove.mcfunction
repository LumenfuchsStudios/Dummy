## * AydenTFoxx @ 2025-02-15 .. 2026-12-27
## * 
## * Forcefully removes a dummy entity from the world.


# Set DeathTime
scoreboard players set @s dummy_lib.clock 80

# Mark as dead
tag @s add dummy_lib.dummy.is_dead

# Run remove event
return run function dummy_lib:events/remove