## * AydenTFoxx @ 2025-01-14 .. 2027-01-01
## * 
## * Pauses the Dummy for a moment then removes it.


#? Inherit dummy_lib's "death" event function
function dummy_lib:events/death


## INIT

# Play audio feedback
execute if score @s c.clock matches 2 run playsound block.glass.break neutral @a[distance=..16] ~ ~ ~

execute unless entity @s[tag=lumenfuchs-dummy.entity.mimic, tag=!lumenfuchs-dummy.dummy.false_mimic] if score @s c.clock matches 2 run playsound block.portal.trigger neutral @a[distance=..32] ~ ~ ~ 2 1.2 0.1
execute if entity @s[tag=lumenfuchs-dummy.entity.mimic, tag=!lumenfuchs-dummy.dummy.false_mimic] if score @s c.clock matches 2 run playsound entity.vex.death neutral @a[distance=..32] ~ ~ ~ 2 0.5 0.1

# Inflict Darkness
effect give @a[distance=..16, tag=!lumenfuchs-dummy.player.purity] darkness 4 0

# Summon lightning (Mimic)
execute if score @s[tag=lumenfuchs-dummy.entity.mimic, tag=!lumenfuchs-dummy.dummy.false_mimic] c.clock matches 2 run summon lightning_bolt ~ ~ ~
execute if score @s[tag=lumenfuchs-dummy.entity.mimic, tag=!lumenfuchs-dummy.dummy.false_mimic] c.clock matches 2 run return run function dummy_lib:utils/force_remove


## LOOP

# R O T A T E
tp @s ~ ~ ~ ~20 ~

# Display visual feedback
particle large_smoke ^ ^0.5 ^0.5 0.0 0.2 0.0 0.01 4 force
particle large_smoke ^ ^0.5 ^-0.5 0.0 0.2 0.0 0.01 4
particle portal ~ ~1 ~ 0.0 0.2 0.0 0.5 8

execute if score @s c.clock matches 59.. run particle flash{color:16777215} ~ ~0.8 ~ 0.0 0.0 0.0 1 1 force


## END

# Display particles
execute if score @s c.clock matches 59.. run particle small_gust ~ ~1 ~


# Drop loot (Dummy)
execute if score @s c.clock matches 59.. if data storage lumenfuchs-dummy:flags { dummy: { drop_loot: true } } \
        if entity @s[tag=lumenfuchs-dummy.entity.dummy] \
        unless entity @s[tag=lumenfuchs-dummy.entity.mimic, tag=!lumenfuchs-dummy.dummy.false_mimic] \
        run loot spawn ~ ~ ~ loot lumenfuchs-dummy:entity/dummy

# Drop loot (Seeker)
execute if score @s c.clock matches 59.. if data storage lumenfuchs-dummy:flags { dummy: { drop_loot: true } } \
        if entity @s[tag=lumenfuchs-dummy.entity.seeker] run return run loot spawn ~ ~ ~ loot lumenfuchs-dummy:entity/seeker

## Increase Purity score
execute if score @s c.clock matches 59.. if entity @s[tag=lumenfuchs-dummy.entity.dummy] \
        run function lumenfuchs-dummy:entity/dummy/utils/add_purity_player with entity @s attack