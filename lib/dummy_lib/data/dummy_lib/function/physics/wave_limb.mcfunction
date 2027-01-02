## * AydenTFoxx @ 2025-01-15 .. 2025-04-07
## * 
## * Swings the limbs slowly, akin to an entity walking.


# Tick clock
scoreboard players add @s[tag=!c.clock_invert] c.clock 5
scoreboard players remove @s[tag=c.clock_invert] c.clock 5

# Invert clock
tag @s[scores={ c.clock=20.. }] add c.clock_invert
tag @s[scores={ c.clock=..-20 }] remove c.clock_invert


# Set rotation
execute store result entity @s Rotation[1] float 1.5 run scoreboard players get @s c.clock

# Set interpolation
data modify entity @s interpolation_duration set value 8