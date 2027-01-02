## * AydenTFoxx @ 2025-03-05 .. 2026-12-29
## * 
## * Returns a player's Void Shard upon failing to use it;
## * Does nothing on Creative mode.


# Remove tag
tag @s remove lumenfuchs-dummy.player.dummy_attack

# Give shard
execute unless entity @s[gamemode=creative] run loot give @s loot lumenfuchs-dummy:item/void_shard

# Fail hard.
return fail