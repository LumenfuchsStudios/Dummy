# Lumenfuchs' Dummy Changelog

Legend:

> ✳️ Meta  
> 🐛 Bugfix  
> ⭐ Feature  
> 🔺 Enhancement  
> 🔧 Technical

## v2.1.0 - [UNRELEASED]

### Codename: `Mimickry`

> [!WARNING]  
> This release brings critical internal changes, and may not be compatible with all worlds from v2.0.1 or prior.
>
> For more details, see [Upgrading to v2.1.0](./upgrading/v2.1.0.md).

* 🔚🐛🎄 BREAKING: Removed Christmas bug. Unfortunately, Krismas was also removed.
  * Krismas shall return again someday... in 2027 or somethin'.

<!-- Totally irrelevant changelog ahead, not much changed this release. ;) -->

* ✳️ Changed license from MIT to Apache 2.0 for all subsequent versions; Earlier releases (v2.0.1 and before) are still licensed under MIT.
* ✳️ Reintroduced version overlays! *Lumenfuchs' Dummy* now boasts the highest compatibility range in all of its history, being compatible with *all* Minecraft versions between `1.21` and `26.4.1`! :0
  * In practice, this means you can finally play *Lumenfuchs' Dummy* with your favorite `1.21.1`-era modpack! Enjoy. :D
  * To be more thorough, the following Minecraft versions have received **full** support as of v2.1.0:
    * Minecraft 1.21.x (1.21, 1.21.1, 1.21.2, 1.21.3, 1.21.4, 1.21.5, 1.21.6, 1.21.7, 1.21.8, 1.21.9, 1.21.10, 1.21.11)
    * Minecraft 26.x (26.1, 26.1.1, 26.1.2, 26.2, 26.3, 26.4, 26.4.1)
  * Snapshots in-between supported versions have been accounted on a best-effort basis, but are *not* officially supported.
* 🐛 Fixed Dummy taking 9 total damage from being hurt by the Cleanser when about to attack a player, instead of 8 damage as intended.
  * Not that big of a bug, but hey, we were squashing 'em all with this update!
* 🐛 Fixed DummyLib entities taking knockback from the closest player in multiplayer, instead of the actual attacking player.
* 🐛 Fixed DummyLib entities using the closest player for reacting to attack effects (e.g. triggering the Cleanser's bonus damage), instead of the player who actually attacked them.
* 🐛 Fixed an outdated link to this changelog file within the in-game update message. Oops!
* 🐛 Fixed Glowstone block not being consumed when used to reduce a Dummy Altar's cooldown.
* 🐛 Fixed Echo Shards not being consumed when used to trigger a certain Dummy Altar ability.
* 🐛 Fixed Dummies and Seekers rotating each other's limbs even if they didn't own that limb.
* ⭐ "Added" Mimics, aggressive foes with much deadlier damage, but greatly reduced durability.
  * Has a 10% chance to replace any Dummy spawn, natural or otherwise (configuration coming soon:tm:)
  * Is faster than a Seeker, with the largest on-contact damage of all three entities (at a whopping 6 damage per hit).
  * Does not stop when stared at, even when "Weeping Dummy" is enabled.
  * Has very little health, but drops nothing when killed. Beware!
    * A Mimic-exclusive drop is planned, but not yet implemented :(
  * Those who have been observing the changelogs know Mimics are an old feature given new life. Say hi to them if you ever spot one in the wild! Or... don't, if you'd rather stay in one piece.
* ⭐ Dummies who are observed for too long can now perform a host of special tricks:
  * Teleport behind the player, typically followed up by charging an attack (if enabled);
  * Teleport above the player, dealing at least one damage (separately from its usual thorns damage);
  * Convert into a False Mimic, granting the Dummy some of the Mimic's traits while still keeping its usual health and teleporting abilities.
    * Unlike true Mimics, False Mimics still drop Dummy loot as usual.
* ⭐ Added separate loot tables for (almost) all unique items. No longer shall one grind the Dummy hoping for a Cleanser just to playtest the datapack.
  * As of v2.1.0, the Dummy Altar Map is the only item to not have its own loot table.
* ⭐ Added separate loot table for the Seeker, with a guaranteed Seeker Spawn Egg and higher odds of dropping the Cleanser.
* ⭐ Hurting a Dummy or Mimic now deals a small thorns damage to the attacker. Guess the Dummy's finally realized what Thorns was actually meant for.
  * As with previous on-hit features, this is guaranteed to only trigger for the *actual* attacker in multiplayer, thanks to recent internal changes to the Dummy's engine (DummyLib). Neat!
* ⭐ Stun-locked Dummies (and Mimics) now have a small chance every tick to "break free", replacing the offending block with fire. As of current, the following requirements must be met for this to occur:
  * The block must be at the Dummy's feet or eye level.
  * There must **not** be a Redstone Block at the Dummy's eyes or feet.
  * "Dummy Griefing" must be enabled in the current world.
  * If all conditions are met, every tick has a 1% chance to break the stunlocking block, replacing it with fire or (if placing fire fails) air.
  * All players within a 64-block radius can hear when a Dummy breaks free of a stunlock.
* ⭐ Sleeping while a Dummy is within stalking distance now forces the player to wake up and teleports the Dummy above them.
* 🔺 Dialed down a bit drop rates for the Dummy's items, as promised from v2.0.1. They are still more common than in prior versions, however.
* 🔺 *Dimensional Bore* now leaves a Tinted Glass at the Dummy's feet. No longer shall you fall into the holes left by a teleporting Dummy.
* 🔺 Increased on-contact damage dealt by Seekers from 2 to 4 damage. Now they stingy.
* 🔺 Reduced default values for certain Dummy settings:
  * "Dummy Staring Distance": 128 -> 32 blocks
  * "Dummy Stalking Distance": 512 -> 64 blocks
  * Don't worry, the Dummy is still just as capable of stalking you from several chunks afar! Existing worlds will not have these settings changed unless manually reset by the user :)
* 🔺 Increased distance for the Dummy Altar's activation rite from 4 to 8 blocks.
* 🔺 The Dummy Altar's structure can now be made of obsidian, in account of recent changes to the `#lumenfuchs-dummy:dummy_material` block tag
  * Despite now being a Dummy Material:tm:, Crying Obsidian is not on the list of possible materials a Dummy Altar can spawn with.
* 🔺 Greatly "expanded" list of biomes the Dummy Altar is allowed to spawn on
  * Mostly just inlined biome tags (in addition to using the tags themselves) to ensure correct behavior in older versions.
* 🔺 Tweaked status effects from negative Purity to be a bit less annoying at -20 Purity.
* 🔺 Tweaked dummy entities' acceleration at low values to be slightly less abrupt.
* 🔺 The Dummy no longer stops UI sounds with its attack ability, mostly due to incompatibilities with older versions.
* 🔺 Tweaking "Appearance" settings now automatically updates existing dummy entities to reflect the new appearance. Enjoy :)
* 🔺 Toggling "Weeping Dummy" off now automatically clears the "looked at" flag of existing dummy entities. Maybe enjoy? :think:
* 🔧 DummyLib entities now reset their limbs when hurt or killed for better parity with vanilla mobs' behavior.
* 🔧 Reorganized settings' internals to be both easier to manage and simpler to extend.
  * As a side effect, several "toggle" functions were removed in favor of using a macro-based alternative. If you were using one of them, see the link above on how to migrate to the new system.
* 🔧 Improved random spawning logic for spawning a Dummy when the player is under open skies.
  * The new system is miles faster than the old one (manually querying valid spawn positions) and replaces it with a default chance of 50% (configuration to be done:tm:), but can only spawn the Dummy in the topmost blocks of the current chunk.
* 🔧 Force-spawns are now allowed to spawn the Dummy up to 4 blocks away from the player, instead of the usual 8-block limit.
* 🔧 Massively expanded "Lumenfuchs" library to contain shared tags, predicates and other behaviors for both Lumenfuchs' Dummy and Golden Arcane.
  * Existing content under DummyLib has been moved or replaced accordingly; See above for a list of all changes.
* 🔧 DummyLib now uses a fixed storage path for retrieving dummy entities' data: `dummy_lib:config`
  * This storage may be freely modified by any dependent packs just before updating their own entities
  * Very big and experimental change, may be dialed back if compatibility between multiple packs using DummyLib proves unfeasible.
* 🔧 DummyLib and Lumenfuchs' Dummy now use scheduled functions to manage tick-rated functions, instead of manually managing score holders to update certain functions every other tick.
  * Existing tick-related score holders (`#dummy_lib_tick_rate_X`) for DummyLib are still kept but marked as deprecated, while Lumenfuchs' Dummy has removed theirs entirely.
  * As a side effect, it is no longer possible to limit the Dummy's tick rate in-game as in v2.0.1 and prior. The datapack now runs at its default settings for all worlds, irrespective of old configuration:
    * `update_a` (physics, damage simulation, death) runs every game tick, or 20 times per second.
    * `update_b` (entity-dependent behavior) runs every *other* tick, or 10 times per second.
* 🔧 Optimized a variety of DummyLib and Lumenfuchs' Dummy functions by separating related command groups into their own functions.
  * Together with the en-masse macro removal and the new tick scheduler, this should make both packs run a fair bit faster on most systems.
* 🔧 Removed block tag `#dummy_lib:transparent` in favor of using the vanilla `#minecraft:blocks_motion` inversely to how the old tag was used.
* 🔧 Removed compatibility fixes for v2.0.1 and prior, as these are now unreachable due to v2.1.0 changes to scoreboard objectives.
* 🔧 Removed unused Dummynomicon book.
* 🔧 Removed Krismas.

## v2.0.1 - 2026-12-25

### Codename: `Hotfix: Unholy Krismas` 🎄

Caused by v2.0:

* 🐛 Fixed Purity evolution messages not having proper translations in either supported languages.
* 🐛 Fixed Portuguese translation not having strings for Purity's state at all.
* 🐛 Fixed Glowstone Dust not reducing a Dummy Altar's cooldown while still being consumed by it. (Altar got hungry)

Prior to v2.0:

* 🐛 Fixed Seeker twitching when stared by a player while targeting another mob. (No more dancing Seekers!)
* 🐛 Fixed Dummy and Seeker taking "ghost hits" if attacked very quickly by a player.
* 🔺 Killing Dummies with the Dummy Altar (using the Cleanser's ritual) now grants one Purity for every affected Dummy.
* 🔺 Hitting a Dummy with a Cleanser just before it attacks now correctly deals 8x damage (which one-shots any Dummy ever).
* 🔺 Attempting to read a player's Purity in a world where Purity is disabled now shows a proper message to inform the player.
* 🔺 The Dummy's special attack no longer interrupts music (when in Creative mode), global sounds (e.g. boss deaths), or the narrator's voice.
* 🔺 Greatly increased the damage of the Void Shard in single- and multi-target modes
  * Single-target mode is now slightly stronger, to better balance its drawback of only hitting one entity at a time.
* 🔺 Greatly increased drop chances and amount of dropped items for the Dummy and Seeker's loot table; Rare items (especially Void Shards) should be much easier to obtain now.
  * This is a temporary change for the holidays, and will most likely be dialed back a little within the next non-hotfix update.
* 🔺 Dummies and Seekers stepping in grass at night no longer play wet grass noises.
  * They still do play wet grass noises when it's raining or thundering, but now independently from time of day.
* 🔧 Added predicate: `dummy_lib:block/is_rainy`
  * Determines if the current block position is exposed and receiving rain.
* 🔧 Reduced DummyLib's forceload anchor's lifespan from `2400` ticks to `200` ticks, as both the Dummy and Seeker simply remove and readd them every tick while forceloading their own chunks. (Not ideal, but 'tis the way of the code)

Anyway, Merry Krism🐛 (bug ate changelog)

## v2.0.0 - 2026-12-24

### Codename: `Unholy Awakening`

Merry Christmas!

* ⚠️ BREAKING: Renamed several features from the shared `lumenfuchs` namespace to `lumenfuchs-dummy`.
  * Affected entries include: advancements (v1.6.0 ones will be revoked), recipes, items, entities, plus any cross-mod feature relying on the old namespace.
  * Existing Dummies/Seekers and Dummy Altars will be automatically updated, but advancements, recipes and items (spawn eggs, Void Shards, The Cleanser, etc.) will not; You will need to re-obtain those if upgrading from v1.6.0 or below.

* ✳️ Updated datapack to Minecraft 26.3 and above; Support for earlier versions will be dropped.
* 🐛 Fixed Dummy Altar's activation being triggered by players in Spectator mode.
* 🐛 Fixed Seeker's advancement being unobtainable without cheats (since v1.6.0).
* 🐛 Fixed Seeker playing the Dummy's targeting sound for nearby players.
* 🐛 Fixed items not being consumed by the Dummy Altar when used in Survival mode.
  * Paper and Redstone Blocks are intentionally not consumed upon use.
* 🐛 Fixed Dummy Altar not using translation strings for displaying the user's Purity.
* 🐛 Fixed Dummy Totem activating the wrong blocks in certain conditions.
* 🐛 Fixed dummy entities being able to be hurt when already dead.
* ⭐ Added several new advancements:
  * "Divine Justice" - Unlocked by obtaining the Cleanser
  * "Crystallized Malice" - Unlocked by obtaining a Void Shard
  * "Ode to The Fallen" - Unlocked by finding a Dummy Altar
  * "Unholy Awakening" - Unlocked by activating a natural Dummy Altar
* ⭐ Added new settings:
  * "Ambient Presence Volume/Pitch": Allows setting the individual volume/pitch of the Dummy's ambient sound.
  * "Ambient Target Volume/Pitch": Allows setting the individual volume/pitch of the Dummy's targetingg sound.
  * "Spawn With Player Under Skylight": Allows the Dummy to spawn near a player exposed to the sky.
  * "Enable Purity": Allows toggling the hidden Purity mechanic on or off.
  * "Lock Purity": Allows "locking" the player's Purity level to its current value, preventing it from changing from interactions with the Dummy. Could make for a fun challenge if you were to lock it at -20...
  * "Despawn Under Sunlight": Allows the Dummy to disappear when day breaks; Keeps the horrors and constant stalking to night-time only.
* 🔺 Moved all spawning-related settings to a dedicated page (instead of crowding "Misc."...)
* 🔺 Changed Purity evolution to be a little more obvious to the player.
* 🔺 Changed several behaviors of the Dummy and Seeker to ignore players with high levels of Purity.
* 🔺 Changed Void Shard to no longer be consumed when failing to hit a target.
* 🔺 Changed Void Shard's alternate mode to be triggered by sneaking, instead of by using the item in your offhand.
* 🔺 Changed some items' spawn rates to be a bit easier on the player.
* 🔺 Changed Dummy Altar's cooldown reduction to actually *care* about which items you use; More expensive items will reduce cooldown faster, instead of all following a fixed rate.
  * The following items may be used, in order of effectiveness:
    * Glowstone Block
    * Glowstone Dust
    * Sugar
* 🔺 Changed Dummy Altar's spawning rules to make it a bit less rare to find.
* 🔺 Dummy Altar now requires an interaction before starting its activation ritual.
* 🔺 Activating a Dummy Altar now costs some of the player's life in return. It's not that lethal, but can kill if the player is already injured enough.
* 🔧 Added block tag: `#dummy_lib:glass` (because the game somehow didn't have one)
* 🔧 Added predicate: `#dummy_lib:is_under_sunlight`
  * Differs a bit in behavior from Golden Arcane's predicate of the same name; Made primarily for the new "Despawn Under Sunlight" setting.
* 🔧 Simplified settings trigger evaluation to not run its commands until necessary (makes `tick.mcfunction` a lil bit smaller!)
* 🔧 Lumenfuchs' Dummy now uses [Beet](https://mcbeet.dev/) for packing its dependencies in one singular file for distribution, meaning DummyLib can now finally be developed as its own individual project!
  * Lumenfuchs' root advancement ("Lumenfuchs Studios") is now also a separate overlay applied on top of Lumenfuchs' Dummy.

## v1.6.0 - 2025-04-10

### Codename: `Old Gods`

* ✳️ Added new "overlay" folder for the 1.21.4-compatible version of the datapack.
  * This overlay will be automatically applied on versions 1.21.2-1.21.4, and ignored otherwise; Essentially, this means all compatible versions will now use the same file! :D
  * The newly-created 1.21.4 branch will be thus deprecated. Oh well.
* 🐛 Fixed bug where the Seeker could not hurt any entities at all.
* ⭐ Added a new naturally-generated structure: the *Dummy Altar*:
  * Generating throughout most of the Overworld, this mysterious structure features a strange block at its center, which activates when approached. When interacted with specific items, it has the ability to directly influence Dummy/Seeker entities around itself.
* 🔺 Reduced the volume of the sound from the Dummy/Seeker's death event.
* 🔺 Changed Seekers to no longer grant Purity scores when killed.
* 🔧 Introduced a new entity tag to indicate an entity should be in a "paralysis" state: `dummy_lib.dummy.paralysis`
* 🔧 Added failsafe to ensure DummyLib entities always have their own GUID.
* 🔧 Increased Dummy/Seeker's "obstacle" avoidance threshold by one block.
  * This means they will now fall up to two blocks high, and climb obstacles up to two blocks tall when pursuing a target.
* 🔧 Changed Dummy/Seeker's gravity to be half as effective while underwater.
* 🔧 Changed Seeker's advancement to be only granted to the player who used its spawn egg.

And for the truly technical and of little relevance to gameplay purposes...

* 🔧 Added the **Mimic**, a Dummy variant who is both faster and stronger, but with one health point.
  * Introduced in a now scrapped structure prototype; The entity tag `lumenfuchs.entity.mimic` makes a Dummy behave like a Mimic.
  * Fun fact: In the original concept, Mimics had the appearance of a Seeker, and would rarely replace a Seeker in one of the scrapped structures.
* 🔧 Added *Dummy Map*, an item which tells the user their distance to the nearest Dummy Altar.
  * Currently only a (working) prototype; Future plans involve proper visuals and better usability.
  * Nonetheless, it does have its own recipe:
    * `minecraft:map`
    * `#lumenfuchs:dummy_material`
    * `minecraft:gold_ingot`
    * `minecraft:echo_shard`, `minecraft:redstone`, or `minecraft:glowstone_dust`
* 🔧 Added biome tags: `#lumenfuchs:has_structure/dummy_altar`, `#lumenfuchs:dummy_altar_biased_to`
* 🔧 Increased `interpolation_duration` from all `wave_limb` functions from `2` to `8`.
* 🔧 Decreased range at which DummyLib's "limb" entities could exist without a dummy entity nearby from `8` blocks to `4` blocks.
* 🔧 Changed *Lumenfuchs' Dummy*'s custom tick rate to use the same as *DummyLib*'s.
* 🔧 Updated several internal "clocks" to be consistent regardless of the datapack's custom tick rate.

## v1.5.1 - 2025-04-02

### Codename: `Hotfix: Folly`

* ✳️ Created new branch for 1.21.2 to 1.21.4-compatible versions of the datapack (`devel-1.21.4`)
  * Releases will now come in two flavors: `1.21.4-` (1.21.2 - 1.21.4) and `1.21.5+` (1.21.5 and above); Versions outside this range remain unsupported.
    * This effectively keeps *Lumenfuchs' Dummy* as a 1.21.2+ project as it's always been. Happy April y'all :)
* 🐛 Fixed translation keys for the Void Shard item being absent in both translation files.
* 🔺 Changed impact of Purity on both extremes:
  * High levels of Purity now prevent the Dummy from warping to the player; The player is also immune to the Dummy's "thorns" damage.
    * The Dummy may still pathfind towards high-Purity players, however.
  * The lowest levels of Purity now make the Void Shard even deadlier than before, but make the Dummy's attack *also* deadlier to the player!
* 🔧 Fixed Seeker's unique tag prefixed with DummyLib's namespace rather than Lumenfuchs's. (i.e. `dummy_lib.entity.seeker` -> `lumenfuchs.entity.seeker`)

## v1.5.0 - 2025-04-01

### Codename: `Ascension`

* ✳️ Added "Hotfix: " prefix to PATCH releases in the changelog for better consistency.
* ✳️ Updated icons for both the Datapack and Resource Pack.
* ✳️ Upgraded minimum game version to 1.21.5; Support for 1.21.4 and below will be dropped.
* 🐛 Fixed datapack's intro message not falling back to English when no translation was available.
* ⭐ Added a new drop for the Dummy: the *Void Shard*.
  * By holding right-click, the player can "charge" a powerful blast of dark energy, akin to the Dummy's own attack.
  * Holding it in the offhand and using the item allows for an alternative attack, which targets multiple mobs at the cost of lessened damage.
  * Exclusively dropped by the Dummy; Drop chance is separate from other items (i.e. it has a separate pool).
* ⭐ Added new *Purity* mechanic for the Dummy:
  * Killing a Dummy/Seeker increases Purity by 1;
  * Summoning a Dummy (via its Totem) decreases Purity by 1;
  * Using the Void Shard has a chance to decrease Purity based on how many targets were hit, if at all.
  * *Purity* affects the following mechanics:
    * High Purity levels prevent the Dummy from naturally spawning near the player and grants the "Ascended Being" advancement;
    * Low Purity levels make the Dummy's natural spawning faster, and grants the "Rotten Within" advancement.
* 🔧 Killing a DummyLib entity now keeps the `minecraft:interaction`'s `attack` NBT.
* 🔧 Introduced a WIP in-game book for relevant info on the datapack's functioning.
  * Can only be given with the `/function lumenfuchs:items/dummy_book` command.

## v1.4.0 - 2025-03-04

### Codename: `DummyLib`

* 🐛 Fixed "Dummy Drops Loot" setting triggering the wrong page in the settings panel.
* 🐛 Fixed trailing punctuation in the English translation of the datapack.
* 🐛 Fixed Dummy walking aimlessly in the wrong direction when too far away from the player.
* ⭐ Overhauled the Dummy's attack ability!
  * Now charges up a powerful blast with tremendous reach, targeted towards the nearest player to the Dummy's position; If none is found, all creatures within a great radius shall suffice instead.
  * The Dummy's attack is powerful, but can be interrupted if the Dummy itself is hurt while charging its attack ability. With the right timing, you can even deal double damage to the Dummy instead.
* ⭐ Added new "Warp" abilities for Dummy, for use when no players can be found in a large radius:
  * *Dimensional Bore* drops the Dummy all the way to the Void, breaking (configurable) any non-indestructible blocks (such as Bedrock) in the way.
    * A random player is also set to immediately attempt a Dummy natural spawning, if conditions are appropriate.
    * This will only trigger if the Dummy is left alone in a dimension with no players at all.
  * *Spatial Fold* causes the Dummy to teleport around its nearest player with the same algorithm used for spawning it.
    * This will trigger when the Dummy can't *stare* a nearby player; If it can still *walk towards them*, the Dummy might cancel this ability in favor of simply walking instead.
* ⭐ Added new setting to control the Dummy's "destructive" abilities.
  * This new setting also defines whether the Dummy and Seeker are able to break light-emitting blocks in their feet, which previously had no means to be disabled.
* 🔺 Dummy's natural spawning no longer ticks if the player is in open skylight.
* 🔺 Dummy's natural spawning now summons a Dummy on light levels 0-7, for consistency with the levels it triggers for the player themselves.
* 🔺 Dummy now only lasts in a world for up to 3600 ticks, after which it despawns in a similar fashion to the Seeker.
* 🔺 The Dummy no longer targets players in Spectator mode for any of its behaviors.
* 🔧 Introduced **DummyLib**, a library for creating Dummy-like entities, with basic behaviors and utility functions for a highly customizable experience.
  * *Lumenfuchs' Dummy*'s both "dummy entities" (Dummy and Seeker) are run with DummyLib!

## v1.3.1 - 2025-02-15

### Codename: `Hotfix: DummyLang`

* ✳️ Separated Dummy's code into `BP` and `RP` folders: The former holds the original datapack; The latter, the newest translations resource pack.
* 🐛 Fixed Dummy/Seeker sinking on Dirt Path blocks.
* ⭐ Added Brazilian Portuguese translation for the Dummy datapack.
* 🔺 Changed Dummy natural spawning sound to be hopefully more noticeable.
* 🔧 Added translation support for the entirety of the datapack.
  * If a proper translation is not found (or the resource pack is not present), the English version is used instead.
  * Debug-only messages are not included or affected by this change.

## v1.3.0 - 2025-02-01

### Codename: `Mood`

* 🐛 Fixed Dummy and Seeker influencing each other's rotation on close range.
* 🐛 Fixed welcoming message being triggered twice when first loading a world in v1.2.2.
* 🐛 Fixed "dummy limbs" left in the world on certain rare bugs having no way of being removed with Survival-friendly methods.
* ⭐ Dummy and Seeker now may randomly break light sources at their position, with the Dummy having a higher chance of doing so.
* ⭐ Added "lock" mechanic to dummy entities when on "redstone source" blocks (Redstone Block and Torch), which prevent all custom behaviors from occurring while active.
* 🔺 "Dummy Material" and "Dummy Hurt Material" have been expanded to allow customization of each individual limb of the Dummy.
  * Their respective pages on the settings panel have been updated accordingly, with a submenu for each setting now available on their usual locations.
* 🔺 Dummy's forceloading behavior now sets an "anchor" on unloaded chunks, which keeps that chunk loaded until the Dummy leaves to the next, or after 60 seconds.
* 🔺 Expanded dummy entities' acceleration mechanic, now momentum can be much stronger in both upwards and downwards directions.
  * The most notable effect of this is the Dummy having a noticeably stronger gravity.
* 🔺 Greatly expanded dummy entities' range of sounds played when stepping on a variety of blocks.
* 🔺 Added particle and audio effects for dummy entities when falling at high speeds.
* 🔺 Reduced Dummy's "tolerance range" (i.e. the range until it starts ignoring obstacles such as gaps and redstone) from `64` to `32` blocks.
* 🔺 Tweaked Dummy/Seeker's death animation.
* 🔺 The Dummy and Seeker will now immediately play their death animation when falling into the Void.
* 🔺 Changing a setting now instantly "refreshes" the settings panel with that change.
  * Does not (yet?) apply to edits via Settings Books.
* 🔺 Moved "Dummy Drops Loot" setting to "Behavior" category on the settings panel.
* 🔺 The Dummy and Seeker no longer walk on "redstone source" blocks above or below their target direction.
* 🔧 Added a "compatibility fix" upon datapack upgrading to prevent breaking existing worlds when updating to v1.3.0.
  * Worlds with the previous "Dummy Material"/"Dummy Hurt Material" format will be automatically updated, with all limbs being set to the old value; This essentially makes this setting behave the same as in earlier versions.
* 🔧 Changed versioning system to correctly set the latest datapack version on first load, and to only cause a reload if the world was already played before.
* 🔧 Changed Dummy and Seeker's transformation property to use decomposed objects instead of matrixes.
* 🔧 Changed dummy entities' damage simulation to occur on the first-phase update instead of the second.
* 🔧 Added block tags for amethyst block variants, iron-related blocks, light-emitting objects, moss-type blocks, and redstone-source blocks.
* 🔧 Added Lightning Bolt to "technical" entity tag.

## v1.2.2 - 2025-01-28

### Codename: `Hotfix: Rogue Dummy`

* 🐛 Fixed Dummy "stealing" limbs from nearby Dummies when spawned too close to one another.
* 🐛 Fixed Seeker (and potentially Dummy) bunny-hopping when attacking/walking towards nearby targets.

## v1.2.1 - 2025-01-28

### Codename: `Hotfix: MissingNoSettings`

* 🐛 Fixed upgrading from previous versions breaking the Dummy's behavior.
* 🔧 Added versioning system to keep track of when the user upgrades their world's datapack from a previous version.
  * For the sake of retroactively fixing previous versions' issues with missing settings, the local version is set to a version behind the latest upon first load. This will be fixed within the next update.

## v1.2.0 - 2025-01-27

### Codename: `Seeker`

* 🐛 Fixed option for reverting settings not working when cheats are disabled.
* ⭐ Added Seeker entity, a Dummy-adjacent being who targets mobs instead of the player.
* ⭐ Added Cleanser item, a tool for ~murdering~ disposing of Dummies and Seekers more easily.
* ⭐ Added loot for defeating the Dummy.
  * Possible loot includes all blocks usable for the Dummy Totem, spawn eggs for the Dummy and the Seeker entities, and the new Cleanser item.
* ⭐ Added new setting for allowing the Dummy to drop any loot (enabled by default).
* 🔺 Changed setting "Spawn under Sunlight" to be enabled by default.
  * It still requires "Natural Spawning" to be enabled, however, which is still disabled by default.
* 🔺 Removed chance for Dummy's natural spawning to fail even if that position was valid.
* 🔺 Greatly shortened intervals for attempting to spawn the Dummy, increasing its effective occurrence.
* 🔧 Added "dummy material" item tag mirroring its respective block tag.

## v1.1.1 - 2025-01-19

### Codename: `Hotfix: Dummy Book`

* 🐛 Fixed datapack incompatibility with versions prior to 1.21.4.
* 🐛 Fixed Dummy freezing its rotation after walking when "stare player" is disabled.
* 🐛 Fixed Dummy's delayed rotation when walking while "stare player" is disabled.
* 🐛 Fixed Dummy's legs out of sync with arms every now and then.
* 🐛 Fixed optional settings' reset button being wrongly linked to the wrong setting.
* ⭐ Added new optional setting for allowing the Dummy to spawn under skylight.
* ⭐ Added new "Settings Book" (in-game: "Write me!") for editing non-boolean (enabled/disabled) settings.
* 🔺 Increased chance to check for a valid spawn location when within range for spawning a Dummy, Dummy spawns should be less rare now.
* 🔺 Reduced Y-axis range for Dummy's natural spawning to 32 blocks.
* 🔺 Reduced duration of Darkness effect when a Dummy spawns to 8 seconds.
* 🔺 Reduced light level requirement for triggering the Dummy's natural spawning mechanic to 5.
* 🔺 Changed Dummy spawning audio cue to only play to the nearest player.

## v1.1.0 - 2025-01-18

### Codename: `Additions`

* ✳️ Added [changelog](#lumenfuchs-dummy-changelog).
* ✳️ Added [advanced usage manual](./USAGE.md).
* 🐛 Fixed Dummy's arms swinging out of sync.
* 🐛 Fixed forceload setting having no effect.
* ⭐ Added datapack icon image.
* ⭐ Added Dummy spawn egg.
  * Obtain with `/function lumenfuchs:dummy/utils/give_spawn_egg`
* ⭐ Added natural spawning mechanic, disabled by default.
* 🔺 The Dummy now recovers health when attacking.
* 🔺 The Dummy now refuses to walk in strongly-powered redstone, or above holes deeper than two blocks.
* 🔺 The Dummy now always faces the player when walking towards them regardless of the world's settings.
* 🔺 Changed Dummy summoning audio feedback.
* 🔺 Changed Dummy's ambience, now sounds are based on the Dummy's position rather than the player's.
* 🔧 Added new advancement for summoning the Dummy for the first time.
* 🔧 Added kelp to "transparent" block tag.
* 🔧 Changed forceloading deactivation range from `1` to `17` blocks.
* 🔧 Removed certain non- pass-through blocks from "transparent" block tag.

## v1.0.0 - 2025-01-16

### Codename: `Release`

* ⭐ Added Dummy.
* ⭐ Added Dummy totem structure.
* 🔧 Added random roll predicates (1%, 5% and 10%) from *Golden Arcane*.
* 🔧 Added predicate for detecting a Dummy totem.
* 🔧 Added "transparent" block tag and "technical" entity tag.
  * Both are borrowed from *Golden Arcane*'s "breathable" and "magic immune" tags, respectively.
* 🔧 Added "dummy material" block tag for all valid materials for the Dummy totem.

<!-- [^nocode]: This update is in very early stages and thus has no official name yet. -->
