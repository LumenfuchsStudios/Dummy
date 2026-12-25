# Display help message
execute as @a[scores={ lumenfuchs-dummy.settings=200 }] run function lumenfuchs-dummy:help


# Display settings panel
execute if entity @s[scores={ lumenfuchs-dummy.settings=1 }] run function lumenfuchs-dummy:settings/_menu
execute if entity @s[scores={ lumenfuchs-dummy.settings=2 }] run function lumenfuchs-dummy:settings/_menu/appearance with storage lumenfuchs-dummy:flags dummy

execute if entity @s[scores={ lumenfuchs-dummy.settings=21 }] run function lumenfuchs-dummy:settings/_menu/appearance_i with storage lumenfuchs-dummy:flags dummy.material
execute if entity @s[scores={ lumenfuchs-dummy.settings=22 }] run function lumenfuchs-dummy:settings/_menu/appearance_ii with storage lumenfuchs-dummy:flags dummy.material_hurt

execute if entity @s[scores={ lumenfuchs-dummy.settings=3 }] run function lumenfuchs-dummy:settings/_menu/ambience with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=4 }] run function lumenfuchs-dummy:settings/_menu/behavior with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=6 }] run function lumenfuchs-dummy:settings/_menu/spawning with storage lumenfuchs-dummy:flags dummy
execute if entity @s[scores={ lumenfuchs-dummy.settings=5 }] run function lumenfuchs-dummy:settings/_menu/misc with storage lumenfuchs-dummy:flags dummy


# Modify settings...
execute as @a[scores={ lumenfuchs-dummy.settings=200.. }] run function lumenfuchs-dummy:settings/_actions


# Reset trigger
scoreboard players enable @s lumenfuchs-dummy.settings
scoreboard players set @s lumenfuchs-dummy.settings 0