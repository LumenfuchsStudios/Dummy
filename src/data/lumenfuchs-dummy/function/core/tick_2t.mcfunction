# Update dummy entities
execute as @e[type=interaction, tag=lumenfuchs-dummy.entity.dummy, tag=!dummy_lib.dummy.is_dead] at @s if loaded ~ ~ ~ run function lumenfuchs-dummy:entity/dummy/update_b with storage lumenfuchs-dummy:flags dummy
execute as @e[type=interaction, tag=lumenfuchs-dummy.entity.seeker, tag=!dummy_lib.dummy.is_dead] at @s if loaded ~ ~ ~ run function lumenfuchs-dummy:entity/seeker/update_b with storage lumenfuchs-dummy:flags dummy

# Update Dummy Altar
execute as @e[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar] at @s if loaded ~ ~ ~ run function lumenfuchs-dummy:block/dummy_altar/update
execute as @e[type=block_display, tag=lumenfuchs-dummy.entity.dummy_altar] at @s if loaded ~ ~ ~ unless entity @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..1] run function lumenfuchs-dummy:block/dummy_altar/utils/remove_self


# Reset schedule
schedule function lumenfuchs-dummy:core/tick_2t 2t replace