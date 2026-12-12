## * AydenTFoxx @ 2025-01-15 .. 2025-04-07
## * 
## * Ticks all code from this library at a custom rate.


## FUNCTION MANAGEMENT

# Tick clock
scoreboard players add #dummy_lib_tick_a dummy_lib.dummy 1
scoreboard players add #dummy_lib_tick_b dummy_lib.dummy 1

# Run update phases
execute if score #dummy_lib_tick_a dummy_lib.dummy >= #dummy_lib_tick_rate_a dummy_lib.dummy run function dummy_lib:__core/tick/a
execute if score #dummy_lib_tick_b dummy_lib.dummy >= #dummy_lib_tick_rate_b dummy_lib.dummy run function dummy_lib:__core/tick/b


## DUMMY FORCELOADER

# Update forceload entities
execute as @e[type=marker, tag=dummy_lib.entity.forceload, distance=0..] at @s run function dummy_lib:utils/forceload/update