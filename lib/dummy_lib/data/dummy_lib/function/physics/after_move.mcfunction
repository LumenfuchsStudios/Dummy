# Display fall particles if momentum was high
execute if score @s dummy_lib.momentum matches 16..37 if block ~ ~-0.001 ~ #blocks_motion unless block ~ ~-0.001 ~ slime_block run playsound entity.generic.small_fall hostile @a[distance=..32] ~ ~ ~ 1 0.8 0.1
execute if score @s dummy_lib.momentum matches 16..37 if block ~ ~-0.001 ~ #blocks_motion if block ~ ~-0.001 ~ slime_block run playsound entity.wind_charge.wind_burst hostile @a[distance=..32] ~ ~ ~ 1 0.8 0.1
execute if score @s dummy_lib.momentum matches 16..44 if block ~ ~-0.001 ~ #blocks_motion run particle gust_emitter_small ~ ~1 ~ 0.1 0.2 0.1 0.5 1

execute if score @s dummy_lib.momentum matches 38.. if block ~ ~-0.001 ~ #blocks_motion run playsound entity.generic.big_fall hostile @a[distance=..32] ~ ~ ~ 1 0.8 0.1
execute if score @s dummy_lib.momentum matches 45.. if block ~ ~-0.001 ~ #blocks_motion run particle explosion_emitter ~ ~1 ~ 0.0 0.0 0.0 0.0 1

# Reset acceleration
execute if block ~ ~-0.1 ~ #blocks_motion run scoreboard players reset @s dummy_lib.momentum


# Debug: Display visual feedback
execute if data storage dummy_lib:flags { debug_mode: 1b } run particle portal ~ ~ ~ 0.0 0.0 0.0 1 3