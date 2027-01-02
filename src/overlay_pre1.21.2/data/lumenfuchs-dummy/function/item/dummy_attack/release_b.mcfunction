## * AydenTFoxx @ 2025-03-05 .. 2027-01-01
## * 
## * Executes an AoE Dummy blast a few blocks ahead of the player.
## ? This variant deals damage to all creatures around the target position.

# Merry Krismas buff!
# And a New Year buff AND nerf! (attack is weaker but is now only limited by distance)


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_blast/release_b

# Play sound (1.21-1.21.1 compat)
playsound ambient.basalt_deltas.mood player @a[distance=..32] ~ ~ ~


# Add attacker tag
tag @s add lumenfuchs-dummy.player.dummy_attack

# Ignore if no valid target nearby
execute anchored eyes positioned ^ ^ ^4 unless entity @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..8] \
		unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..8] \
		run return run function lumenfuchs-dummy:item/dummy_attack/__fail


# Damage mob
execute anchored eyes positioned ^ ^ ^4 as @e[type=!#c:technical, type=!player, distance=..8] \
		run damage @s 10 sonic_boom by @p

# Damage Dummy
execute anchored eyes positioned ^ ^ ^4 as @n[type=interaction, tag=dummy_lib.entity, distance=..8, limit=4] at @s \
		run function dummy_lib:events/on_hit/hit_by_cleanser


# Display visual feedback
execute anchored eyes positioned ^ ^ ^4 run particle soul_fire_flame ~ ~1.2 ~ 0.3 0.5 0.3 0.06 16 force
execute anchored eyes positioned ^ ^ ^4 run particle flash ~ ~ ~ 0.0 0.0 0.0 1 1 force

execute anchored eyes positioned ^ ^ ^4 at @e[type=!#c:technical, type=!player, distance=..8] run particle large_smoke ~ ~0.8 ~ 0.15 0.3 0.15 0.05 16
execute anchored eyes positioned ^ ^ ^4 at @e[type=!#c:technical, type=!player, distance=..8] run particle explosion ~ ~1 ~ 0.0 0.0 0.0 1 1 force


# Play audio feedback
playsound entity.warden.sonic_boom master @a[distance=..32] ~ ~ ~ 1 0.8 0.1
playsound ambient.crimson_forest.additions master @a[distance=..32] ~ ~ ~ 0.5 1 0.1


# Spawn Evoker Fangs
execute anchored eyes positioned ^ ^-1 ^4 align y unless block ~ ~ ~ #blocks_motion \
		unless entity @s[distance=..1] run summon evoker_fangs ~0.5 ~ ~0.5

execute anchored eyes positioned ^ ^-1 ^4 align y unless block ~ ~ ~ #blocks_motion \
		unless entity @s[distance=..1] run summon evoker_fangs ~-0.5 ~ ~0.5

execute anchored eyes positioned ^ ^-1 ^4 align y unless block ~ ~ ~ #blocks_motion \
		unless entity @s[distance=..1] run summon evoker_fangs ~-0.5 ~ ~-0.5

execute anchored eyes positioned ^ ^-1 ^4 align y unless block ~ ~ ~ #blocks_motion \
		unless entity @s[distance=..1] run summon evoker_fangs ~0.5 ~ ~-0.5

# Spawn Lightning (low Purity)
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		anchored eyes positioned ^ ^-1 ^4 align y unless block ~ ~ ~ #blocks_motion \
		if entity @s[distance=2.., scores={ lumenfuchs-dummy.purity=..-14 }] run summon lightning_bolt ~ ~ ~


# Remove tag
tag @s remove lumenfuchs-dummy.player.dummy_attack

# Remove Purity
execute if predicate c:random/20 run function lumenfuchs-dummy:entity/dummy/utils/revoke_purity

execute anchored eyes positioned ^ ^ ^4 at @e[type=!#c:technical, type=!player, distance=..3, limit=4] at @s if predicate c:random/25 \
	run function lumenfuchs-dummy:entity/dummy/utils/revoke_purity