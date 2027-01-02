## Ignore if owner is still nearby
execute at @e[type=interaction, tag=dummy_lib.entity, distance=..6] if function dummy_lib:utils/is_matching_guid run return fail


# DEBUG: Display warning
execute if data storage dummy_lib:flags { debug_mode: true } run say Removing stray limb!

# Force remove limb
return run function dummy_lib:utils/force_remove