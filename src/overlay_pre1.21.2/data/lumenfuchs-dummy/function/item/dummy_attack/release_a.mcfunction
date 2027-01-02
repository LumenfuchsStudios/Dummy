## * AydenTFoxx @ 2025-03-05 .. 2027-01-01
## * 
## * Executes a single-target Dummy blast a few blocks ahead of the player.
## ? This variant deals damage to the closest creature to the target position.

# Merry Krismas buff!
# Merry New Year nerf! (jk jk)


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_blast/release_a

# Play sound (1.21-1.21.1 compat)
playsound ambient.basalt_deltas.mood player @a[distance=..32] ~ ~ ~


# Add attacker tag
tag @s add lumenfuchs-dummy.player.dummy_attack

# Ignore if no valid target nearby
execute anchored eyes positioned ^ ^ ^4 unless entity @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5] \
		unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] \
		run return run function lumenfuchs-dummy:item/dummy_attack/__fail


# Damage mob
execute anchored eyes positioned ^ ^ ^4 unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] \
		run damage @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5] 12 sonic_boom by @s

# Damage Dummy
execute anchored eyes positioned ^ ^ ^4 as @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] at @s \
		run function dummy_lib:events/on_hit/hit_by_cleanser


# Display visual feedback
execute anchored eyes positioned ^ ^ ^4 run particle soul_fire_flame ~ ~1.2 ~ 0.3 0.5 0.3 0.06 16 force
execute anchored eyes positioned ^ ^ ^4 run particle flash ~ ~ ~ 0.0 0.0 0.0 1 1 force

execute anchored eyes positioned ^ ^ ^4 unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] \
		at @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5] \
		run particle large_smoke ~ ~0.8 ~ 0.15 0.3 0.15 0.05 16

execute anchored eyes positioned ^ ^ ^4 unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] \
		at @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5] \
		run particle explosion ~ ~1 ~ 0.0 0.0 0.0 1 1 force


# Play audio feedback
playsound entity.warden.sonic_boom master @a[distance=..32] ~ ~ ~ 1 1.2 0.1
playsound ambient.crimson_forest.mood master @a[distance=..32] ~ ~ ~ 0.5 0.8 0.1


# Spawn Evoker Fang
execute anchored eyes positioned ^ ^-1 ^4 unless entity @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] \
		at @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5] \
		unless entity @s[distance=..1] run summon evoker_fangs ~ ~ ~

execute anchored eyes positioned ^ ^-1 ^4 at @n[type=interaction, tag=dummy_lib.entity, distance=..4.5] \
		unless entity @s[distance=..1] run summon evoker_fangs ~ ~1 ~

# Inflict debuff (low Purity)
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } \
		anchored eyes positioned ^ ^-1 ^4 align y unless block ~ ~ ~ #blocks_motion \
		if entity @s[distance=1.., scores={ lumenfuchs-dummy.purity=..-12 }] run effect give @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5, limit=3] wither 4 2


# Remove tag
tag @s remove lumenfuchs-dummy.player.dummy_attack

# Remove Purity
execute if predicate c:random/10 run function lumenfuchs-dummy:entity/dummy/utils/revoke_purity

execute anchored eyes positioned ^ ^ ^4 if entity @n[type=!#c:technical, tag=!lumenfuchs-dummy.player.dummy_attack, tag=!lumenfuchs-dummy.player.purity, distance=..4.5] if predicate c:random/50 \
	run function lumenfuchs-dummy:entity/dummy/utils/revoke_purity