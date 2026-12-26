# Remove stray limbs if a dummy entity was killed without removing them
execute as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, distance=0..] \
        at @s \
        unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..3] \
        run function dummy_lib:events/death

# Reset clock
scoreboard players set #dummy_lib_tick_a dummy_lib.dummy 0