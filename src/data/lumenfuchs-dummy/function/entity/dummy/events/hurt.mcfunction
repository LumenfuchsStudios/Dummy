## * AydenTFoxx @ 2025-01-14 .. 2026-12-29
## * 
## * Simulates the dummy taking damage.

# Merry Krismas! Now you can one-shot the Dummy.


## Apply thorns

# Prepare data
data modify storage dummy_lib:temp hurt.UUID set from entity @s attack.player
data modify storage dummy_lib:temp hurt.item set from storage dummy_lib:data items.dummy_lib.dummy_remover
data modify storage dummy_lib:temp hurt.command set value "damage @s 1 thorns by @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy, distance=..0.1]"

# Harm attacker
function dummy_lib:utils/execute/as_player_unless_items with storage dummy_lib:temp hurt

# Remove data
data remove storage dummy_lib:temp hurt


## Stop attack

# Blunder attack if near end
execute if score @s c.clock matches 100.. run function lumenfuchs-dummy:entity/dummy/events/attack_fail

# Revert attack trigger
execute if score @s c.clock matches 1.. run scoreboard players set @s c.clock -20
execute if score @s c.clock matches 1.. run tag @s remove dummy_lib.dummy.is_floating