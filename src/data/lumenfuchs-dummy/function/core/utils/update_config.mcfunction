data modify storage dummy_lib:config dummy.material set from storage lumenfuchs-dummy:flags dummy.material
data modify storage dummy_lib:config dummy.material_hurt set from storage lumenfuchs-dummy:flags dummy.material_hurt

execute as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_hurt] at @s run function dummy_lib:utils/reset_material
execute as @e[type=interaction, tag=dummy_lib.entity, tag=dummy_lib.dummy.is_hurt, scores={ c.dummy=5..7 }] at @s run function dummy_lib:utils/set_hurt_overlay