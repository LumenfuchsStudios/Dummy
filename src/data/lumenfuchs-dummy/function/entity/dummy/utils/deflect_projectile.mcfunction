data modify entity @s Motion set value [0.0, 0.0, 0.0]
data modify entity @s acceleration_power set value 0.0

execute facing entity @n[type=interaction, tag=dummy_lib.entity, distance=..2] eyes run tp @s ^ ^0.1 ^-0.15