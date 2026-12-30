## * AydenTFoxx @ 2025-01-13 .. 2026-12-29
## * 
## * Updates the Dummy with its unique behavior.


## Break free of stunlock at a chance
execute if predicate dummy_lib:block/dummy_stunlock unless block ~ ~ ~ redstone_block if data storage lumenfuchs-dummy:flags { dummy: { griefing: 1b } } if predicate c:random/1 run return run setblock ~ ~ ~ fire destroy

## Ignore if current block is a Redstone Torch or Block.
execute if predicate dummy_lib:block/dummy_stunlock run return fail

## Ignore if on paralysis
execute if entity @s[tag=dummy_lib.dummy.paralysis] run return fail


## # MISC

# Prevent players from sleeping
execute as @a[tag=!lumenfuchs-dummy.player.purity, distance=..64] at @s if block ~ ~ ~ #beds if data entity @s { SleepTimer: 60s } \
        as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy, distance=..64] \
        run function lumenfuchs-dummy:entity/dummy/events/special/warp_to_player

# Teleport if stared at
scoreboard players add @s[tag=lumenfuchs-dummy.dummy.looked_at] lumenfuchs-dummy.purity 1

execute if score @s[tag=lumenfuchs-dummy.dummy.looked_at] lumenfuchs-dummy.purity matches 120..600 \
        if predicate c:random/50 \
        at @p[tag=!lumenfuchs-dummy.player.purity, distance=..128] \
        run function lumenfuchs-dummy:entity/dummy/events/special/warp_behind_player

execute if score @s[tag=lumenfuchs-dummy.dummy.looked_at] lumenfuchs-dummy.purity matches 800.. \
        at @p[tag=!lumenfuchs-dummy.player.purity, distance=..128] \
        run function lumenfuchs-dummy:entity/dummy/events/special/warp_behind_player

scoreboard players reset @s[tag=!lumenfuchs-dummy.dummy.looked_at, scores={ lumenfuchs-dummy.purity=1.. }] lumenfuchs-dummy.purity


## # TIMER

# Add score
scoreboard players operation @s lumenfuchs-dummy.settings += #dummy_lib_tick_rate_b c.dummy

# Remove self
$execute if entity @s[tag=lumenfuchs-dummy.entity.mimic] unless entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=..$(stalk_player_distance)] run return run function dummy_lib:events/on_hit/hit_by_remover_stick
execute if score @s lumenfuchs-dummy.settings matches 3600.. run return run function dummy_lib:events/remove


## # AUDIO-VISUAL

# Turn to player
$execute if data storage lumenfuchs-dummy:flags { dummy: { stare_player: true } } if entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=0.5..$(stare_player_distance)] run function lumenfuchs-dummy:entity/dummy/utils/turn_towards_player
$execute if data storage lumenfuchs-dummy:flags { dummy: { stalk_player: true } } if entity @s[tag=dummy_lib.dummy.is_walking] unless entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=..$(stare_player_distance)] anchored eyes run function lumenfuchs-dummy:entity/dummy/utils/turn_towards_player


# Wave limbs
execute if entity @s[tag=dummy_lib.dummy.is_walking, tag=!lumenfuchs-dummy.entity.mimic] as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, tag=!dummy_lib.dummy_limb.torso, tag=!dummy_lib.dummy_limb.head, distance=..2, limit=8] if function dummy_lib:utils/is_matching_guid run function dummy_lib:physics/wave_limb
execute if entity @s[tag=dummy_lib.dummy.is_walking, tag=lumenfuchs-dummy.entity.mimic] as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, tag=!dummy_lib.dummy_limb.torso, tag=!dummy_lib.dummy_limb.head, distance=..2, limit=8] if function dummy_lib:utils/is_matching_guid run function dummy_lib:physics/wave_limb_strong

execute if entity @s[tag=dummy_lib.dummy.is_hurt] as @e[type=item_display, tag=dummy_lib.entity.dummy_limb, tag=!dummy_lib.dummy_limb.torso, tag=!dummy_lib.dummy_limb.head, distance=..2, limit=8] if function dummy_lib:utils/is_matching_guid run function dummy_lib:physics/wave_limb_strong


# Play ambience (presence)
$execute if predicate c:random/1 as @a[distance=..$(stare_player_distance)] \
		run playsound $(ambience_presence) hostile @s ^ ^ ^ $(ambience_presence_volume) $(ambience_presence_pitch) 0.1

# Play ambience (target)
$execute if predicate c:random/5 as @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=..$(stalk_player_distance)] \
		run playsound $(ambience_target) hostile @s ^ ^ ^4 $(ambience_target_volume) $(ambience_target_pitch) 0.2


## # BEHAVIOR

## Despawn

# Despawn if despawn_under_sunlight is enabled and the Dummy is under sunlight
execute if data storage lumenfuchs-dummy:flags { dummy: { despawn_under_sunlight: true } } if predicate c:location/is_under_sunlight \
		if entity @s[tag=lumenfuchs-dummy.dummy.is_natural] run return run function dummy_lib:events/remove


## Move

# Detect player looking at dummy
$execute if data storage lumenfuchs-dummy:flags { dummy: { freeze_when_stared: true } } unless entity @s[tag=lumenfuchs-dummy.entity.mimic] \
		at @p[gamemode=!spectator, distance=$(stalk_player_threshold)..$(stare_player_distance)] \
		positioned ^ ^ ^1 \
		facing entity @s feet \
		positioned ^ ^ ^-1 \
		if entity @p[gamemode=!spectator, distance=..0.8] \
		run tag @s add lumenfuchs-dummy.dummy.looked_at

# Remove looking tag
execute if entity @s[tag=lumenfuchs-dummy.dummy.looked_at] at @p positioned ^ ^ ^1 facing entity @s feet positioned ^ ^ ^-1 unless entity @p[gamemode=!spectator, distance=..0.8] run tag @s remove lumenfuchs-dummy.dummy.looked_at


# Start walking
$execute unless entity @s[tag=dummy_lib.dummy.is_walking] unless score @s c.clock matches 1.. \
		if entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=$(stalk_player_threshold)..$(stalk_player_distance)] if predicate c:random/5 \
		run tag @s add dummy_lib.dummy.is_walking

# Stop walking
$execute if entity @s[tag=dummy_lib.dummy.is_walking, tag=!lumenfuchs-dummy.entity.mimic] unless entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=$(stalk_player_threshold)..$(stalk_player_distance)] run function dummy_lib:physics/reset_limbs
$execute if entity @s[tag=dummy_lib.dummy.is_walking, tag=!lumenfuchs-dummy.entity.mimic] unless entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=$(stalk_player_threshold)..$(stalk_player_distance)] run tag @s remove dummy_lib.dummy.is_walking

execute if entity @s[tag=dummy_lib.dummy.is_walking] if entity @p[gamemode=!spectator, distance=..32] \
		positioned ^ ^ ^0.2 if predicate dummy_lib:block/dummy_avoid \
		run tag @s remove dummy_lib.dummy.is_walking

tag @s[tag=dummy_lib.dummy.is_walking, tag=lumenfuchs-dummy.dummy.looked_at] remove dummy_lib.dummy.is_walking


# Move towards nearest player
execute if entity @s[tag=dummy_lib.dummy.is_walking, tag=!lumenfuchs-dummy.dummy.looked_at, tag=!lumenfuchs-dummy.entity.mimic] run function dummy_lib:physics/move { direction: "^ ^ ^0.1" }
execute if entity @s[tag=dummy_lib.dummy.is_walking, tag=!lumenfuchs-dummy.dummy.looked_at, tag=lumenfuchs-dummy.entity.mimic] run function dummy_lib:physics/move { direction: "^ ^ ^0.5" }


## Mimic

## Apply damage
execute if entity @s[tag=lumenfuchs-dummy.entity.mimic] \
		if data storage lumenfuchs-dummy:flags { dummy: { harm_on_touch: true } } \
		as @e[type=!#c:technical, tag=!lumenfuchs-dummy.player.purity, distance=..1] \
		run damage @s 6 thorns by @n[type=interaction, tag=lumenfuchs-dummy.entity.mimic, distance=..2]

## Ignore if Mimic
execute if entity @s[tag=lumenfuchs-dummy.entity.mimic, tag=!lumenfuchs-dummy.dummy.false_mimic] run return fail


## Warp

# Tunnel downwards if no player is found in current dimension
execute unless entity @p[gamemode=!spectator, distance=0..] \
		run return run function lumenfuchs-dummy:entity/dummy/events/teleport/dimension

# Teleport to nearest player if none can be targeted by the Dummy
$execute unless entity @p[gamemode=!spectator, distance=0..$(stare_player_distance)] unless entity @s[tag=dummy_lib.dummy.is_walking] \
		run return run function lumenfuchs-dummy:entity/dummy/events/teleport/distance


# Reset warp trigger
execute if score @s c.dummy matches 20.. if entity @p[distance=0..] run scoreboard players reset @s c.dummy

## Ignore if False Mimic
execute if entity @s[tag=lumenfuchs-dummy.dummy.false_mimic] run return fail


## Attack

# Harm non-player entities (ignored by Purity)
execute if data storage lumenfuchs-dummy:flags { dummy: { harm_on_touch: true } } as @e[type=!#c:technical, tag=!lumenfuchs-dummy.player.purity, distance=..1] \
		run damage @s 2 thorns by @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy, distance=..2]


# Prepare attack
$execute if data storage lumenfuchs-dummy:flags { dummy: { attack_player: true } } unless entity @s[tag=dummy_lib.dummy.is_walking] \
		if entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=..$(attack_player_distance)] \
		run function lumenfuchs-dummy:entity/dummy/utils/attack_prepare

execute if data storage lumenfuchs-dummy:flags { dummy: { attack_player: true } } if score @s[tag=!dummy_lib.dummy.is_walking] c.clock matches 120.. \
		run function lumenfuchs-dummy:entity/dummy/utils/attack_prepare

# Run attack
execute if data storage lumenfuchs-dummy:flags { dummy: { attack_player: true } } if score @s[tag=!dummy_lib.dummy.is_walking] c.clock matches 160.. \
		run function lumenfuchs-dummy:entity/dummy/events/attack


# Revert attack prep
$execute unless entity @p[gamemode=!spectator, tag=!lumenfuchs-dummy.player.purity, distance=..$(attack_player_distance)] if score @s[tag=!dummy_lib.dummy.is_walking] c.clock matches 1..119 run function lumenfuchs-dummy:entity/dummy/utils/attack_revert

# Remove floating tag
execute if entity @s[tag=dummy_lib.dummy.is_floating] unless score @s c.clock matches 1.. run tag @s remove dummy_lib.dummy.is_floating