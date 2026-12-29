data modify entity @s interpolation_duration set value 8

$tp @s $(direction)

execute if entity @s[tag=dummy_lib.dummy_limb.head] at @s run return run tp @s ~ ~1.64 ~
execute if entity @s[tag=dummy_lib.dummy_limb.torso] at @s run return run tp @s ~ ~1 ~

execute if entity @s[tag=dummy_lib.dummy_limb.l_arm] at @s run return run tp @s ~ ~1.4 ~
execute if entity @s[tag=dummy_lib.dummy_limb.r_arm] at @s run return run tp @s ~ ~1.4 ~

execute if entity @s[tag=dummy_lib.dummy_limb.l_leg] at @s run return run tp @s ~ ~0.7 ~
execute if entity @s[tag=dummy_lib.dummy_limb.r_leg] at @s run return run tp @s ~ ~0.7 ~