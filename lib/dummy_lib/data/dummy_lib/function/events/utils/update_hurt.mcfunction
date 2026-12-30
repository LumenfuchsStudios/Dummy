# Enable invulnerability frames
scoreboard players remove @s c.dummy 1
scoreboard players set @s[scores={ c.dummy=-1 }] c.dummy 7


# Display "red" hurt overlay
execute if score @s c.dummy matches 7 run function dummy_lib:utils/set_hurt_overlay

# Reset color
execute if score @s c.dummy matches 4 run function dummy_lib:utils/reset_material

# Reset rotation
execute if score @s c.dummy matches 0 run function dummy_lib:physics/reset_limbs


# Reset invulnerability
tag @s[scores={ c.dummy=..0 }] remove dummy_lib.dummy.is_hurt

scoreboard players reset @s[scores={ c.dummy=..0 }] c.dummy