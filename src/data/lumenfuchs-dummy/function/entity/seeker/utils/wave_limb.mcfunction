## * AydenTFoxx @ 2025-01-27 .. 2025-04-07
## * 
## * Swings the limbs somewhat swiftly, resembling more an actual entity's walk cycle.


# Tick clock
scoreboard players add @s[tag=!c.clock_invert] c.clock 8
scoreboard players remove @s[tag=c.clock_invert] c.clock 8

# Invert clock
tag @s[scores={ c.clock=24.. }] add c.clock_invert
tag @s[scores={ c.clock=..-24 }] remove c.clock_invert


# Set rotation
execute store result entity @s Rotation[1] float 1.5 run scoreboard players get @s c.clock

# Set interpolation
data modify entity @s interpolation_duration set value 8