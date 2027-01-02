## * AydenTFoxx @ 2027-01-01
## * 
## * Toggles Weeping Angel mechanics for the Dummy.

# Happy New Year!


## Set

# Remove tag
execute if data storage lumenfuchs-dummy:flags { dummy: { freeze_when_stared: true } } run tag @e[type=interaction, tag=dummy_lib.entity, tag=lumenfuchs-dummy.dummy.looked_at] remove lumenfuchs-dummy.dummy.looked_at

# Disable setting
execute if data storage lumenfuchs-dummy:flags { dummy: { freeze_when_stared: true } } run return run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "freeze_when_stared", value: 321, name: "freeze_when_stared" }


## Reset

# Enable setting
function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "freeze_when_stared", value: 307, name: "Weeping" }