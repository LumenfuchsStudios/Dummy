damage @p 1 mob_attack by @s

execute as @p run function lumenfuchs:misc/sickness_overlay


execute positioned ^1 ^2 ^-1 align xz positioned ~0.5 ~ ~0.5 run function lumenfuchs-dummy:entity/dummy/summon

execute at @s run return run function dummy_lib:utils/force_remove