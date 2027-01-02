## * AydenTFoxx @ 2025-01-27 .. 2027-01-01
## * 
## * Turns the Seeker towards its target mob.
## * Also plays stepping noises while walking towards that mob.


# Look at mob
execute if entity @n[type=!#c:technical, type=!player, distance=1..] as @n[type=item_display, tag=dummy_lib.dummy_limb.head, distance=..3] at @s \
		run tp @s ~ ~ ~ facing entity @n[type=!#c:technical, type=!player, distance=1..] eyes

execute if entity @n[type=!#c:technical, type=!player, distance=1..] as @n[type=item_display, tag=dummy_lib.dummy_limb.head, distance=..3] \
		store result entity @s Rotation[1] float 0.5 run data get entity @s Rotation[1]


# Add score
execute if data storage lumenfuchs-dummy:flags { dummy: { stare_player: true } } \
		as @e[type=item_display, tag=dummy_lib.dummy_limb.torso, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run scoreboard players operation @s c.dummy += #dummy_lib_tick_rate_b c.dummy

# Ignore if not in attack mode until delay is ready
# If stare_player is disabled, this is ignored entirely.
execute if data storage lumenfuchs-dummy:flags { dummy: { stare_player: true } } unless entity @s[tag=lumenfuchs-dummy.dummy.is_attacking] \
		unless score @n[type=item_display, tag=dummy_lib.dummy_limb.torso, distance=..3] c.dummy matches 10.. run return fail


# Play audio if walking
execute if entity @s[tag=dummy_lib.dummy.is_walking] if score @n[type=item_display, tag=dummy_lib.dummy_limb.torso, distance=..3] c.dummy matches 10.. \
		run function dummy_lib:events/utils/play_step_noise


## Copy mob's rotation

# Limbs
execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, tag=!dummy_lib.dummy_limb.head, distance=..3] \
		if function dummy_lib:utils/is_matching_guid at @s run tp @s ~ ~ ~ facing entity @n[type=!#c:technical, type=!player, distance=..128] eyes

# Seeker
tp @s ~ ~ ~ facing entity @n[type=!#c:technical, type=!player, distance=..128]

## Remove Y-axis rotation

# Limbs
execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, tag=!dummy_lib.dummy_limb.head, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s Rotation[1] set value 0.0f

# Seeker
execute if entity @n[type=!#c:technical, type=!player, distance=..32] run data modify entity @s Rotation[1] set value 0.0f


# Add interpolation
execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, tag=!dummy_lib.dummy_limb.head, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run data modify entity @s interpolation_duration set value 20

# Reset score
execute as @e[type=item_display, tag=dummy_lib.dummy_limb.torso, distance=..3] \
		if function dummy_lib:utils/is_matching_guid \
		run scoreboard players reset @s c.dummy