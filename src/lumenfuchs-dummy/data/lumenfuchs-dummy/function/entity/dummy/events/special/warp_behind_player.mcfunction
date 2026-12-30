execute as @p run function lumenfuchs:misc/cave_noise


execute if predicate c:random/50 run return run function lumenfuchs-dummy:entity/dummy/events/special/warp_to_player


execute if predicate c:random/20 run tag @s add lumenfuchs-dummy.dummy.false_mimic

tag @s[tag=lumenfuchs-dummy.dummy.false_mimic] remove lumenfuchs-dummy.dummy.looked_at

execute if entity @s[tag=lumenfuchs-dummy.dummy.false_mimic] at @s run particle flame ~ ~1 ~ 0.01 0.05 0.01 0.05 20 force
execute if entity @s[tag=lumenfuchs-dummy.dummy.false_mimic] run return run tag @s add lumenfuchs-dummy.entity.mimic


execute positioned ^ ^0.5 ^-2 align xz positioned ~0.5 ~ ~0.5 run function lumenfuchs-dummy:entity/dummy/summon

execute at @s run return run function dummy_lib:utils/force_remove