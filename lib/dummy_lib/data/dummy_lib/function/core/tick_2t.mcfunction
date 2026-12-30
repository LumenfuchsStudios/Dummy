## * AydenTFoxx @ 2026-12-27 .. 2026-12-29
## * 
## * Ticks always-run functions of this library every other tick.


## DUMMY

# Remove stray limbs if a dummy entity was killed without removing them
execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb] \
        at @s \
        if loaded ~ ~ ~ \
        unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..1.5] \
        run function dummy_lib:events/stray_remove

# Update constant dummy entities' behavior
execute as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_dead] \
        at @s \
        if loaded ~ ~ ~ \
        run function dummy_lib:update_b


## DUMMY FORCELOAD

# Update forceload entities
execute as @e[type=marker, tag=dummy_lib.entity.forceload] at @s run function dummy_lib:utils/forceload/update


## SCHEDULE

# Reset schedule
schedule function dummy_lib:core/tick_2t 2t replace