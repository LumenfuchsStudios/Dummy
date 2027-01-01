## * AydenTFoxx @ 2025-04-05 .. 2025-12-31
## * 
## * Returns the user's current Purity level, without impacting it at all.
## * So far, this is the only method of directly accessing one's Purity value.

# I've once though about being called Aydden... nah.
# Ayddan is a funnier one, but (sorta?) already taken

# Merry Krismas: Gimme some damn feedback.


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/dummy_altar/get_purity

# Ignore if Altar is busy
execute as @n[type=interaction, tag=lumenfuchs-dummy.entity.dummy_altar, distance=..8] if score @s c.clock matches 1.. run return fail

# Ignore if Purity is disabled
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: false } } run return run title @s actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity.fail", "fallback": "Purity is disabled in this world.", "color": "red" }


# Set Purity score if none is found
execute unless score @s lumenfuchs-dummy.purity matches -20..20 run scoreboard players add @s lumenfuchs-dummy.purity 0

# Display message
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run title @s actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity.locked", "fallback": "Your Purity is %s to %s.", "with": [ { "translate": "lumenfuchs-dummy.dummy_altar.locked", "fallback": "locked", "color": "gray" }, { "score": { "name": "@s", "objective": "lumenfuchs-dummy.purity" } } ] }
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run title @s[scores={ lumenfuchs-dummy.purity=8.. }] actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity.locked", "fallback": "Your Purity is %s to %s.", "color": "yellow", "with": [ { "translate": "lumenfuchs-dummy.dummy_altar.locked", "fallback": "locked", "color": "gold" }, { "score": { "name": "@s", "objective": "lumenfuchs-dummy.purity" } } ] }
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run return run title @s[scores={ lumenfuchs-dummy.purity=..-8 }] actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity.locked", "fallback": "Your Purity is %s to %s.", "color": "red", "with": [ { "translate": "lumenfuchs-dummy.dummy_altar.locked", "fallback": "locked", "color": "dark_red" }, { "score": { "name": "@s", "objective": "lumenfuchs-dummy.purity" } } ] }

title @s actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity", "fallback": "Your Purity is %s.", "with": [ { "score": { "name": "@s", "objective": "lumenfuchs-dummy.purity" } } ] }
title @s[scores={ lumenfuchs-dummy.purity=8.. }] actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity", "fallback": "Your Purity is %s.", "color": "yellow", "with": [ { "score": { "name": "@s", "objective": "lumenfuchs-dummy.purity" } } ] }
title @s[scores={ lumenfuchs-dummy.purity=..-8 }] actionbar { "translate": "lumenfuchs-dummy.dummy_altar.get_purity", "fallback": "Your Purity is %s.", "color": "red", "with": [ { "score": { "name": "@s", "objective": "lumenfuchs-dummy.purity" } } ] }