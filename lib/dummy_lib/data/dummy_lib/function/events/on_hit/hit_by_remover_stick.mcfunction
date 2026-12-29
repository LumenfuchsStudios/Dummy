## * AydenTFoxx @ 2026-12-27
## * 
## * Compatibility feature for Golden Arcane's Remover Stick item.


# Ignore if dead
execute if entity @s[tag=dummy_lib.dummy.is_dead] run return fail


# Smite thy foe
summon lightning_bolt

# Force remove
return run function dummy_lib:utils/force_remove