## * AydenTFoxx @ 2025-01-14 .. 2027-01-01
## * 
## * Simulates the dummy entity taking damage.

## ? Function Arguments:
#? torso: The ID of the material for the dummy entity's hurt particles; Reuses the torso's material by default.

# Merry Krismas hotfix! Stop being hurt by the ghosts man.


# Ignore if invulnerable
execute if entity @s[tag=dummy_lib.dummy.is_hurt] run return run data remove entity @s attack

# Ignore if dead
execute if entity @s[tag=dummy_lib.dummy.is_dead] run return fail


# Display audiovisual feedback
execute unless entity @s[tag=dummy_lib.dummy.is_dead] run playsound entity.generic.hurt neutral @a[distance=..16] ~ ~ ~
$execute unless entity @s[tag=dummy_lib.dummy.is_dead] run particle block{ block_state: { id: $(torso), Name: $(torso) } } ~ ~1 ~ 0.0 0.0 0.0 1.0 12


# Prepare data
data modify storage dummy_lib:temp hurt.UUID set from entity @s attack.player

# If harming item was Golden Arcane's Remover Stick, instantly perish.
data modify storage dummy_lib:temp hurt.item set from storage dummy_lib:data items.goldark.remover_stick
data modify storage dummy_lib:temp hurt.command set value "function dummy_lib:events/on_hit/hit_by_remover_stick"

function dummy_lib:utils/execute/if_items_player with storage dummy_lib:temp hurt

# If harming item was The Cleanser, deal extra damage
data modify storage dummy_lib:temp hurt.item set from storage dummy_lib:data items.dummy_lib.dummy_remover
data modify storage dummy_lib:temp hurt.command set value "function dummy_lib:events/on_hit/hit_by_cleanser"

function dummy_lib:utils/execute/if_items_player with storage dummy_lib:temp hurt

# Remove data
data remove storage dummy_lib:temp hurt


# Remove health
scoreboard players remove @s dummy_lib.health 1

# Ignore if now dead
execute if score @s dummy_lib.health matches ..0 run return run function dummy_lib:events/death


# Stop walking
tag @s[tag=dummy_lib.dummy.is_walking] remove dummy_lib.dummy.is_walking


# Prepare data
data modify storage dummy_lib:temp hurt.UUID set from entity @s attack.player
data modify storage dummy_lib:temp hurt.command set value "function dummy_lib:physics/move { direction: \"^ ^1 ^-0.5\" }"

# Apply knockback
function dummy_lib:utils/execute/facing_player with storage dummy_lib:temp hurt

# Remove data
data remove storage dummy_lib:temp hurt


# Add tag
tag @s add dummy_lib.dummy.is_hurt

# Reset limbs
function dummy_lib:physics/reset_limbs

# Remove trigger
data remove entity @s attack