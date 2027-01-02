## * AydenTFoxx @ 2025-01-14 .. 2027-01-01
## * 
## * Pauses the dummy entity for a moment, then removes it.


# Reset clock (from previous wave functions)
scoreboard players reset @s[tag=!dummy_lib.dummy.is_dead] c.clock

# Play audio feedback
execute unless entity @s[tag=dummy_lib.dummy.is_dead] run playsound entity.generic.death neutral @a[distance=..16] ~ ~ ~ 1

# Reset limbs
execute unless entity @s[tag=dummy_lib.dummy.is_dead] run function dummy_lib:physics/reset_all_limbs


# Add tag
tag @s[tag=!dummy_lib.dummy.is_dead] add dummy_lib.dummy.is_dead

# Add score
scoreboard players add @s c.clock 1


# Remove dummy
execute if score @s c.clock matches 60.. run function dummy_lib:events/remove