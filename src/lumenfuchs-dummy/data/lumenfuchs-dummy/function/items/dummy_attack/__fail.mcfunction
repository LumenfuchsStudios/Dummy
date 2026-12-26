## * AydenTFoxx @ 2025-03-05 .. 2025-04-01
## * 
## * Returns a player's Void Shard upon failing to use it;
## * Does nothing on Creative mode.


# Remove tag
tag @s remove lumenfuchs-dummy.player.dummy_attack

# Give shard
execute unless entity @s[gamemode=creative] run function lumenfuchs-dummy:items/dummy_attack/__give

# Fail hard.
return fail