## * AydenTFoxx @ 2025-04-01 .. 2026-12-24
## * 
## * Increments a given player's Purity score.

## ? Function Arguments:
#? player: The UUID of the player to be affected by this function.


## Ignore if Purity is disabled
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run return fail

## Ignore if max purity
execute if score @s lumenfuchs-dummy.purity matches 20.. run return 0


# Increase score
scoreboard players add @s lumenfuchs-dummy.purity 1


# Update Purity tag
execute if score @s lumenfuchs-dummy.purity matches 16 if predicate dummy_lib:random/10 \
        run tag @s[tag=!lumenfuchs-dummy.player.purity] add lumenfuchs-dummy.player.purity

execute if score @s lumenfuchs-dummy.purity matches 18 if predicate dummy_lib:random/50 \
        run tag @s[tag=!lumenfuchs-dummy.player.purity] add lumenfuchs-dummy.player.purity

execute if score @s lumenfuchs-dummy.purity matches 20.. \
        run tag @s[tag=!lumenfuchs-dummy.player.purity] add lumenfuchs-dummy.player.purity


# Grant advancement
advancement grant @s[scores={ lumenfuchs-dummy.purity=12.. }] only lumenfuchs-dummy:purity

# Apply purity changes
function lumenfuchs-dummy:dummy/utils/purity/__update