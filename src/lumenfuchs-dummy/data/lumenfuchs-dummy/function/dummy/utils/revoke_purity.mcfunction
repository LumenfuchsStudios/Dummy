## * AydenTFoxx @ 2025-04-01 .. 2026-12-24
## * 
## * Decrements a given player's Purity score.

## ? Function Arguments:
#? UUID: The UUID of the player to be affected by this function.


## Ignore if Purity is disabled
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run return fail

## Ignore if min purity
execute if score @s lumenfuchs-dummy.purity matches ..-20 run return 0


# Decrease score
scoreboard players remove @s lumenfuchs-dummy.purity 1


# Update Purity tag
execute if score @s lumenfuchs-dummy.purity matches 19 if predicate dummy_lib:random/10 \
        run tag @s[tag=lumenfuchs-dummy.player.purity] remove lumenfuchs-dummy.player.purity

execute if score @s lumenfuchs-dummy.purity matches 17 if predicate dummy_lib:random/50 \
        run tag @s[tag=lumenfuchs-dummy.player.purity] remove lumenfuchs-dummy.player.purity

execute if score @s lumenfuchs-dummy.purity matches ..15 \
        run tag @s[tag=lumenfuchs-dummy.player.purity] remove lumenfuchs-dummy.player.purity


# Grant advancement
advancement grant @s[scores={ lumenfuchs-dummy.purity=..-12 }] only lumenfuchs-dummy:damnation

# Apply purity changes
function lumenfuchs-dummy:dummy/utils/purity/__update