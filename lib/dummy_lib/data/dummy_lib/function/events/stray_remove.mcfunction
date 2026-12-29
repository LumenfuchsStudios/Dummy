## Ignore if owner is still nearby
execute at @e[type=interaction, tag=dummy_lib.entity, distance=..8] if function dummy_lib:utils/is_matching_guid run return fail


# Force remove limb
return run function dummy_lib:utils/force_remove