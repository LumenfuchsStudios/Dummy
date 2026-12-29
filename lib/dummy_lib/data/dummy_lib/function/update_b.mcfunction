## * AydenTFoxx @ 2025-01-13 .. 2026-12-27
## * 
## * Updates the dummy with shared, immutable behavior.


#? Failsafe: Set GUID
execute unless score @s c.guid matches 1.. run function dummy_lib:utils/create_guid


## Ignore unless stunlock is opted-in
execute unless entity @s[tag=dummy_lib.dummy.allow_stunlock] run return fail


# Display paralysis if current block is a Redstone Torch or Block.
execute if predicate dummy_lib:block/dummy_stunlock run \
		return run particle dust{ color: 12062476, scale: 1.2 } ~ ~0.5 ~ 0.2 0.3 0.2 1.0 8 force

# Display paralysis if manually stunlocked (e.g. by a Dummy Altar)
execute if entity @s[tag=dummy_lib.dummy.paralysis] run \
		return run particle dust{ color: 1402304, scale: 1.2 } ~ ~0.5 ~ 0.2 0.3 0.2 1.0 8 force