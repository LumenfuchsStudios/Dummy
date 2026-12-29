## * AydenTFoxx @ 2025-01-30 .. 2026-12-29
## * 
## * Updates the forceloading entity's behavior.

# It be Krismas.
# Well, not anymore!


## DEBUG: Display position
execute if data storage dummy_lib:flags { debug_mode: true } run particle end_rod ~ ~1 ~ 0.0 0.0 0.0 0.01 1 force

## DEBUG: Warn if unloaded
execute if data storage dummy_lib:flags { debug_mode: true } unless loaded ~ ~ ~ run particle portal ~ ~1 ~ 0.1 0.1 0.1 1 4 force



# Tick clock
scoreboard players operation @s c.clock += #dummy_lib_tick_rate_b dummy_lib.dummy

# Remove entity
execute if score @s c.clock matches 100.. run function dummy_lib:utils/forceload/remove