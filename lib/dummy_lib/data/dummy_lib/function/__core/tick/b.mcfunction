# Update constant dummy entities' behavior
execute as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_dead, distance=0..] \
        at @s \
        if loaded ~ ~ ~ \
        run function dummy_lib:update_b

# Reset clock
scoreboard players set #dummy_lib_tick_b dummy_lib.dummy 0