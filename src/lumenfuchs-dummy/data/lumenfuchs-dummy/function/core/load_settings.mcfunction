## * AydenTFoxx @ 2025-01-15 .. 2026-12-29
## * 
## * Loads all settings for the datapack at their default values.


## * DUMMY

##? Appearance

## (dummy.material) | Default: "black_concrete"
# The default material for the Dummy.
execute unless data storage lumenfuchs-dummy:flags dummy.material \
        run function lumenfuchs-dummy:settings/utils/bulk_edit_material { setting: "material", material: "black_concrete" }

## (dummy.material_hurt) | Default: "red_concrete"
# The default material for the Dummy's hurt state.
execute unless data storage lumenfuchs-dummy:flags dummy.material_hurt \
        run function lumenfuchs-dummy:settings/utils/bulk_edit_material { setting: "material_hurt", material: "red_concrete" }


##? Behavior

#? Misc.

## (dummy.forceload_chunks) | Default: ON
# Forceloads the chunk at the Dummy's position (unless it is already loaded by other means, such as a nearby player).
execute unless data storage lumenfuchs-dummy:flags dummy.forceload_chunks run data modify storage lumenfuchs-dummy:flags dummy.forceload_chunks set value true

## (dummy.drop_loot) | Default: ON
# Allows the Dummy to drop random items upon death.
execute unless data storage lumenfuchs-dummy:flags dummy.drop_loot run data modify storage lumenfuchs-dummy:flags dummy.drop_loot set value true

## (dummy.griefing) | Default: ON
# Allows the Dummy to commit destructive actions in the world, such as breaking torches and tunneling through dimensions.
execute unless data storage lumenfuchs-dummy:flags dummy.griefing run data modify storage lumenfuchs-dummy:flags dummy.griefing set value true

## (dummy.purity) | Default: ON
# Toggles the Purity mechanic, allowing the Dummy to spawn more or less often based on previous interactions with the player.
execute unless data storage lumenfuchs-dummy:flags dummy.purity run data modify storage lumenfuchs-dummy:flags dummy.purity set value true

## (dummy.lock_purity) | Default: OFF
# Prevents Purity from being modified by Dummy interactions while still allowing its effects to be observed in-game.
execute unless data storage lumenfuchs-dummy:flags dummy.lock_purity run data modify storage lumenfuchs-dummy:flags dummy.lock_purity set value false


#? Spawning

## (dummy.natural_spawning) | Default: ON
# Allows the Dummy to spawn naturally in complete darkness.
execute unless data storage lumenfuchs-dummy:flags dummy.natural_spawning run data modify storage lumenfuchs-dummy:flags dummy.natural_spawning set value true

## (dummy.spawn_under_skylight) | Default: ON
# Allows the Dummy to spawn in blocks with direct view to the sky.
execute unless data storage lumenfuchs-dummy:flags dummy.spawn_under_skylight run data modify storage lumenfuchs-dummy:flags dummy.spawn_under_skylight set value true

## (dummy.spawn_with_player_under_skylight) | Default: ON
# Allows the Dummy to spawn in blocks with direct view to the sky.
execute unless data storage lumenfuchs-dummy:flags dummy.spawn_with_player_under_skylight run data modify storage lumenfuchs-dummy:flags dummy.spawn_with_player_under_skylight set value true

## (dummy.despawn_under_sunlight) | Default: ON
# Allows the Dummy to despawn when exposed to sunlight.
execute unless data storage lumenfuchs-dummy:flags dummy.despawn_under_sunlight run data modify storage lumenfuchs-dummy:flags dummy.despawn_under_sunlight set value true


#? Weirdness

## (dummy.stare_player) | Default: ON
# The Dummy will always stare the nearest player, or look forwards if the player is too far away. Does not influence the Dummy's stalking range.
execute unless data storage lumenfuchs-dummy:flags dummy.stare_player run data modify storage lumenfuchs-dummy:flags dummy.stare_player set value true

## (dummy.stare_player_distance) | Default: 128 (8 chunks)
# The distance at which the Dummy will stare the nearest player, in blocks.
execute unless data storage lumenfuchs-dummy:flags dummy.stare_player_distance run data modify storage lumenfuchs-dummy:flags dummy.stare_player_distance set value 128


## (dummy.stalk_player) | Default: ON
# The Dummy will constantly walk towards the nearest player's position.
execute unless data storage lumenfuchs-dummy:flags dummy.stalk_player run data modify storage lumenfuchs-dummy:flags dummy.stalk_player set value true

## (dummy.stalk_player_distance) | Default: 128 (8 chunks)
# The distance at which the Dummy will follow nearby players, in blocks. Distances past this threshold will cause the Dummy to respawn around the nearest player.
execute unless data storage lumenfuchs-dummy:flags dummy.stalk_player_distance run data modify storage lumenfuchs-dummy:flags dummy.stalk_player_distance set value 128

## (dummy.stalk_player_threshold) | Default: 8
# The distance at which the Dummy will stop approaching a player, in blocks. If lower than or equal to its attack distance, the Dummy immediately follows up with its near-range attack.
execute unless data storage lumenfuchs-dummy:flags dummy.stalk_player_threshold run data modify storage lumenfuchs-dummy:flags dummy.stalk_player_threshold set value 8


## (dummy.freeze_when_stared) | Default: ON
# Prevents the Dummy from walking towards the player while being looked at.
execute unless data storage lumenfuchs-dummy:flags dummy.freeze_when_stared run data modify storage lumenfuchs-dummy:flags dummy.freeze_when_stared set value true


#? Hostility

## (dummy.harm_on_touch) | Default: ON
# Mobs who touch the Dummy will take 2 (1 heart) thorns damage.
execute unless data storage lumenfuchs-dummy:flags dummy.harm_on_touch run data modify storage lumenfuchs-dummy:flags dummy.harm_on_touch set value true


## (dummy.attack_player) | Default: ON
# Enables the Dummy's ability to perform its "attack" ability when near a player.
execute unless data storage lumenfuchs-dummy:flags dummy.attack_player run data modify storage lumenfuchs-dummy:flags dummy.attack_player set value true

## (dummy.attack_player_distance) | Default: 4
# The distance at which the Dummy may perform its "attack" ability, in blocks. Also defines the max distance at which mobs (including the player) may be affected by the Dummy's ability.
execute unless data storage lumenfuchs-dummy:flags dummy.attack_player_distance run data modify storage lumenfuchs-dummy:flags dummy.attack_player_distance set value 4


#? Ambience

## (dummy.ambience_presence) | Default: "block.stone.break"
# The ambient sound played occasionally by the Dummy to players within staring distance.
execute unless data storage lumenfuchs-dummy:flags dummy.ambience_presence run data modify storage lumenfuchs-dummy:flags dummy.ambience_presence set value "block.stone.break"

## (dummy.ambience_presence_volume) | Default: 2.0
# The volume of the ambient sound played occasionally by the Dummy to players within staring distance.
execute unless data storage lumenfuchs-dummy:flags dummy.ambience_presence_volume run data modify storage lumenfuchs-dummy:flags dummy.ambience_presence_volume set value 2.0

## (dummy.ambience_presence_pitch) | Default: 0.5
# The pitch of the ambient sound played occasionally by the Dummy to players within staring distance.
execute unless data storage lumenfuchs-dummy:flags dummy.ambience_presence_pitch run data modify storage lumenfuchs-dummy:flags dummy.ambience_presence_pitch set value 0.5


## (dummy.ambience_target) | Default: "ambient.soul_sand_valley.additions"
# The ambient sound played by the Dummy to the player it is currently following.
execute unless data storage lumenfuchs-dummy:flags dummy.ambience_target run data modify storage lumenfuchs-dummy:flags dummy.ambience_target set value "ambient.soul_sand_valley.additions"

## (dummy.ambience_target_volume) | Default: 1.0
# The volume of the ambient sound played by the Dummy to the player it is currently following.
execute unless data storage lumenfuchs-dummy:flags dummy.ambience_target_volume run data modify storage lumenfuchs-dummy:flags dummy.ambience_target_volume set value 1.0

## (dummy.ambience_target_pitch) | Default: 1.5
# The pitch of the ambient sound played by the Dummy to the player it is currently following.
execute unless data storage lumenfuchs-dummy:flags dummy.ambience_target_pitch run data modify storage lumenfuchs-dummy:flags dummy.ambience_target_pitch set value 1.5


## * Sync defaults with DummyLib
data modify storage dummy_lib:config dummy set from storage lumenfuchs-dummy:flags dummy

execute as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_hurt] at @s run function dummy_lib:utils/reset_material