# Lumenfuchs' Dummypedia: How to Dummy

Your official guide on anything weird crawling out of darkness to haunt you.

## The Dummy

![The Dummy standing by an Oak tree.](../.github/assets/dummy_tree.png)

The Dummy is a condensed mass of darkness, said to be from the depths of the Void. Some even go as far as to say it is an omen which seeks those who are abandoned by their gods.

By default, the Dummy can spawn naturally near *any* player standing in darkness for too long, even if otherwise illuminated by skylight (see [#Natural Spawning](#dummynatural_spawning-default-true) for details and configuration). Alternatively, the player may summon it directly by either of two methods:

* Running the command: `/function lumenfuchs-dummy:entity/dummy/summon`
* Building a Dummy Totem, a golem-like structure made with any vanilla black-dyed material in a T shape and a Glowstone block at its top.

![The Dummy Totem constructed with four black concrete blocks and a Glowstone atop the middle.](../.github/assets/dummy_totem.png)

### Stats

The Dummy has 8 health (4 hearts), and moves at a rate of roughly half a block per second. Despite looking solid, its highly volatile material damages anything it touches, dealing 2 `thorns` damage (1 heart).

If present, players may hear knocking, something breaking in the distance, or the faint sound of wind abnormally agitated. When those sounds become louder, the Dummy is near.

### Behaviors

The Dummy has a set of default behaviors whenever there are players within its detection range:

### Range-dependent behaviors

| Range (inclusive) | Behavior |
| :---------------: | -------- |
| 64 blocks (4 chunks) | The Dummy *stalks* the nearest player, walking towards their position. It phases through blocks and climbs small ledges, but will avoid holes and strongly powered redstone. |
| 32 blocks (2 chunks) | The Dummy *stares* the nearest player, facing its body towards its target. If stared back, it freezes. |
| 4 blocks | The Dummy charges its signature "attack", a powerful blast of grim energy with a nigh-unlimited range. |

When no players are within range, the Dummy may perform a *teleporting* ability instead:

| Any player nearby? | Behavior |
| :----------------: | -------- |
| In the same dimension | *Spatial Fold* - Teleport to a random block within 4-32 blocks of the nearest player. |
| Nowhere to be found | *Dimensional Bore* - Break all blocks below the Dummy until hitting rock bottom, which forces the Dummy to despawn. Unbreakable blocks (such as Bedrock or Operator blocks) are ignored, causing the Dummy to simply "phase" through them. |

Both abilities have a small "windup" period, which *can* be interrupted if a player walks into range before the Dummy teleports away.

## Settings

The datapack provides settings for tweaking nearly all of the Dummy's behavior, divided in five categories. All settings are set at the first world load (i.e. when first opening the world with the datapack enabled), and are not restored if removed unless the `first_load` flag is removed (either manually or when upgrading from an earlier version).

> Flags are bits of data saved at storage `lumenfuchs-dummy:flags`, which tell the datapack how to operate. All settings are saved as flags in the same location.
>
> To see all flags in the current world, run `/data get storage lumenfuchs-dummy:flags`

All settings can be seen and edited on the datapack's **settings panel**, accessible by running the command `/trigger lumenfuchs-dummy:settings` (or `/function lumenfuchs-dummy:settings` if you have operator permissions in your world).

### Appearance

#### dummy.material (Default: `minecraft:black_concrete`)

This defines the `id` of the item used by the Dummy's limbs. Works best when set to a block, as it fully shows the Dummy's model. If set to `minecraft:air`, the Dummy is invisible.

Has several suffixed variants, each for a given part of the Dummy's body: `.head`, `.torso`, `left_arm`, `right_arm`, `.left_leg`, and `.right_leg`. The suffix `_all` (`dummy.material_all`) sets all previous variants to its value, similar to this setting's behavior prior to v1.3.0. The `_all` flag is always removed after being applied.

Some textures can look off here, as all limbs except the head will display a stretched texture instead of its original resolution.

#### dummy.material_hurt (Default: `minecraft:red_concrete`)

This defines the `id` of the item used by the Dummy's limbs when it is hit by a player. Works best as a red-tinted block, which replicates real mobs' red overlay when hurt. If set to the same as `dummy.material`, this effect is disabled.

As with the above, has several suffixed variants, each for a given part of the Dummy's body: `.head`, `.torso`, `left_arm`, `right_arm`, `.left_leg`, and `.right_leg`. The suffix `_all` (`dummy.material_all`) sets all previous variants to its value, similar to this setting's behavior prior to v1.3.0. The `_all` flag is always removed after being applied.

As with the above setting, materials may vary in how well they fit the Dummy's model.

### Ambience

#### dummy.ambience_presence (Default: `block.stone.break`)

Defines the resource location of the sound played by the Dummy to all players within `dummy.stare_player_distance`.

#### dummy.ambience_presence_volume (Default: `2.0`)

Defines the volume of the sound played by the Dummy to all players within `dummy.stare_player_distance`.

#### dummy.ambience_presence_pitch (Default: `0.5`)

Defines the pitch of the sound played by the Dummy to all players within `dummy.stare_player_distance`.

#### dummy.ambience_target (Default: `ambient.soul_sand_valley.additions`)

Defines the resource location of the sound played by the Dummy to the nearest player within `dummy.stare_player_distance`.

#### dummy.ambience_target_volume (Default: `1.0`)

Defines the volume of the sound played by the Dummy to the nearest player within `dummy.stare_player_distance`.

#### dummy.ambience_target_pitch (Default: `1.5`)

Defines the pitch of the sound played by the Dummy to the nearest player within `dummy.stare_player_distance`.

### Behavior

#### dummy.stare_player (Default: `true`)

If the Dummy should always turn towards the nearest player in range. When set to `false`, the Dummy maintains its rotation unless when walking towards its target.

If disabled while `dummy.stalk_player` is enabled, the Dummy will still turn towards the player when walking to their position.

#### dummy.stare_player_distance (Default: `32` blocks)

Defines the max distance the Dummy can stare players, measured in blocks. When `dummy.stare_player` is enabled, the Dummy will always look in the direction of the nearest player within this range.

This also defines the max distance at which the Dummy will freeze if looked at, even if `dummy.stare_player` is set to false.

#### dummy.stalk_player (Default: `true`)

If the Dummy should walk towards the nearest player in range. When set to `false`, the Dummy remains stationary unless punched around.

The Dummy will not walk in the following conditions, regardless of this setting:

* The Dummy is being stared at while `dummy.freeze_when_stared` is enabled;
* The block the Dummy would walk to is a Redstone Wire (with power 10 or above), or a redstone power source (e.g. a Redstone Torch or Block);
* There is a hole deeper than two blocks where the Dummy would walk to.
  * A hole is determined if the two blocks *below* the target position are NOT of type `#blocks_motion`.
* There is a wall higher than two blocks where the Dummy would walk to.
  * A wall is determined if the block *at* and *above* the target position are of type `#blocks_motion`.

#### dummy.stalk_player_distance (Default: `64` blocks)

Defines the max distance the Dummy can walk towards players, measured in blocks. When `dummy.stalk_player` is enabled, the Dummy will move towards its target player as long as other conditions allow.

If no players are within this range, the Dummy is completely static; Acceleration and contact damage are still applied, however, and if `dummy.forceload_chunks` is enabled, the Dummy still force-loads its current chunk.

#### dummy.stalk_player_threshold (Default: `8` blocks)

Defines the max distance the Dummy will approach its target player. When `dummy.stalk_player` is enabled, the Dummy will stop moving while within this distance.

This range is also used to measure the minimal distance the Dummy will check for if it is being stared at.

#### dummy.freeze_when_stared (Default: `true`)

If the Dummy should stop moving while being looked at. When set to `false`, the Dummy will move towards the player as long as conditions allow. Has no effect if `dummy.stalk_player` is disabled.

The actual range of "staring" is wide enough that "looking in the general direction" will still trigger this feature. At default game settings, the Dummy can still be seen walking if viewed from the very edge of the player's field of view.

#### dummy.hurt_on_touch (Default: `true`)

If the Dummy should harm mobs on physical contact. When set to `true`, the Dummy deals 2 `thorns` damage (1 heart) and a small knockback to any creature within a `0.5` block range. Otherwise, has no effects.

Mobs damaged by this feature do not aggro on the Dummy, and may get killed on their own by it.

#### dummy.drop_loot (Default: `true`)

If enabled, the Dummy will drop a random item from its own loot table. These include all blocks from the `#lumenfuchs:dummy_material` item tag, spawn eggs for the Dummy and Seeker entities, and the Cleanser item, which deals massively extra damage to all entities added by the datapack.

The following table describes the Dummy's possible loot:

| Item | Weight |
| :--- | :----: |
| <img src="https://minecraft.wiki/images/Invicon_Black_Concrete.png" alt="Black Concrete" style="width: 16px; height: auto;" /> Random Block | 50 (74%) |
| Empty | 8 (11%) |
| <img src="https://minecraft.wiki/images/Invicon_Wither_Skeleton_Spawn_Egg.png" alt="Wither Skeleton Spawn Egg" style="width: 16px; height: auto;" /> Dummy Spawn Egg | 4 (5%) |
| <img src="https://minecraft.wiki/images/Invicon_Endermite_Spawn_Egg.png" alt="Endermite Spawn Egg" style="width: 16px; height: auto;" /> Seeker Spawn Egg | 3 (4%) |
| <img src="https://minecraft.wiki/images/Invicon_Debug_Stick.gif" alt="Stick (Enchanted)" style="width: 16px; height: auto;" /> The Cleanser | 2 (2%) |

All odds are calculated with a `luck` value of `0`; Higher values make rarer drops more common, as well as giving a chance for multiple items to drop at once.

In addition to the above, a second loot table is also rolled:

| Item | Weight |
| :--- | :----: |
| Empty | 5 (83%) |
| <img src="https://minecraft.wiki/images/Invicon_Echo_Shard.png" alt="Echo Shard" style="width: 16px; height: auto;" /> Void Shard | 1 (16%) |

As with the previous table, higher luck values make rarer items more common, as well as increasing the amount of dropped items.

### Spawning

#### dummy.natural_spawning (Default: `true`)

If enabled, the Dummy has a chance to naturally spawn in dark areas when the player is in a poorly lit environment.

When enabled, standing in a location with light level of 5 or lower has a chance to spawn a Dummy every 8-10 minutes. While within this range, the game has a 10% chance to choose a random block in a 32x16x32 radius around the player. Then, the following is checked:

* If a Dummy entity is already present, it immediately fails.
* If `dummy.spawn_under_skylight` is disabled and the block can see the sky, it fails.
* If the target block or the block above it are not of type `#dummy_lib:transparent`, it fails.

If all conditions pass, a Dummy is summoned at that position; Players within a 32-block radius receive 8 seconds of Darkness II, and the closest player hears a cave sound ("Eerie noise" in subtitles), indicating they're most likely to be targeted by the newly spawned Dummy.

#### dummy.spawn_under_skylight (Default: `true`)

If enabled and `dummy.natural_spawning` is also set to `true`, the Dummy is able to spawn in blocks with no cover above it (i.e. directly exposed to the sky). This mainly allows the Dummy to spawn on the world's surface as opposed to only within caves or under unlit structures.

#### dummy.spawn_with_player_under_skylight (Default: `true`)

If enabled and `dummy.natural_spawning` is also set to `true`, the Dummy is able to spawn when the *player* is directly exposed to the sky. This brings the Dummy's spawning rules a lot closer to how real hostile mobs typically spawn around the player.

#### dummy.despawn_under_sunlight (Default: `true`)

If enabled, naturally-spawned Dummies disappear if exposed to the sky as soon as daytime approaches. Does nothing if `dummy.natural_spawning` is set to `false`.

### Miscellaneous

#### dummy.forceload_chunks (Default: `true`)

If enabled, the Dummy will force-load its current position whenever unloaded. When set to `false`, the Dummy will not move or perform any of its behaviors (including physics) until within loaded chunks again.

When triggered, the Dummy creates a "forceload anchor" at its position; When entering a new unloaded chunk, the previous anchor is removed and a new one is added. If the Dummy enters a chunk loaded by other means (e.g. the player or a chunk loader machine), the leftover anchor is removed after 60 seconds have passed.

#### dummy.griefing (Default: `true`)

If enabled, the Dummy's *Dimensional Bore* ability will be able to break blocks below itself when activated; Furthermore, luminous blocks (`#lumenfuchs:luminous`) will be randomly broken if the Dummy steps on them. When set to `false`, the Dummy will simply "sink" into terrain, and will not affect blocks within the world.

This setting will not change the 3x3x3 area at which blocks are broken upon building a Dummy Totem.

#### dummy.purity (Default: `true`)

If enabled, interacting with this datapack's features may alter a hidden score called *Purity* (`lumenfuchs-dummy.purity`). Purity affects a range of features, including:

- How often the Dummy may spawn around a player.
- How deadly the Dummy's attack (plus its Void Shard item) is to its victims.
- Whether or not the Dummy is allowed to target a player at all (either for spawning or attacking).

Purity is typically gained by defeating Dummies (but not Seekers!), and may be lost by either activating Dummy Totems (and spawning a Dummy) or by using the Void Shard item against other creatures.

Purity is capped from -20 (negative max) to 20 (positive max), and cannot be reset except via commands:

> `/scoreboard players reset @s lumenfuchs-dummy.purity` to reset your own Purity score;  
> `/scoreboard players reset @a lumenfuchs-dummy.purity` to reset *all* online players' Purity scores.
> 
> See the [Minecraft Wiki page](https://minecraft.wiki/w/Commands/scoreboard#Players_commands) on the `/scoreboard` command for its full syntax and uses.

#### dummy.lock_purity (Default: `false`)

If enabled, Purity cannot be gained or lost by its usual means, and may only be directly modified via commands (see above).

---

[Return to top](#lumenfuchs-dummypedia-how-to-dummy)
