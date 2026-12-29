## * AydenTFoxx @ 2025-01-16 .. 2025-03-02
## * 
## * Updates the Dummy with entity-like physics and behavior.


## FORCE-LOADING

# Remove forceload
execute if data storage lumenfuchs-dummy:flags { dummy: { forceload_chunks: true } } unless loaded ~ ~ ~ \
        as @e[type=marker, tag=dummy_lib.entity.forceload, distance=..64] at @s run function dummy_lib:utils/forceload/remove

## Ignore if dead
execute if loaded ~ ~ ~ if entity @s[tag=dummy_lib.dummy.is_dead] run return run function lumenfuchs-dummy:entity/dummy/events/death

# Add forceload
execute if data storage lumenfuchs-dummy:flags { dummy: { forceload_chunks: true } } unless loaded ~ ~ ~ run function dummy_lib:utils/forceload/create


## Ignore if unloaded
execute unless loaded ~ ~ ~ run return fail


## BEHAVIOR

# Simulate damage
execute if data entity @s attack run function lumenfuchs-dummy:entity/dummy/events/hurt

# Break light sources
execute if data storage lumenfuchs-dummy:flags { dummy: { griefing: true } } if predicate c:random/10 \
        if block ~ ~ ~ #lumenfuchs-dummy:luminous unless block ~ ~ ~ redstone_torch run setblock ~ ~ ~ air destroy

## MISC

# Prevent players from sleeping
execute as @a[tag=!lumenfuchs-dummy.player.purity] at @s if block ~ ~ ~ #beds if data entity @s { SleepTimer: 60s } run damage @s 1 mob_attack_no_aggro at ~ ~ ~

#? Inherit dummy_lib's update_a function
function dummy_lib:update_a