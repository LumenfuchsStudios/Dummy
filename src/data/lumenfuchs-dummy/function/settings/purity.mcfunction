## * AydenTFoxx @ 2026-12-24 .. 2027-01-01
## * 
## * Toggles Purity mechanics when interacting with the Dummy.

# Merry (almost) Christmas!


## Set

# Reset tags
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } run tag @a[tag=lumenfuchs-dummy.player.purity] add lumenfuchs-dummy.player.purity_disabled
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } run tag @a[tag=lumenfuchs-dummy.player.purity] remove lumenfuchs-dummy.player.purity

# Disable setting
execute if data storage lumenfuchs-dummy:flags { dummy: { purity: true } } run return run function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "purity", value: 321, name: "Purity" }


## Reset

# Restore tags
tag @a[tag=lumenfuchs-dummy.player.purity_disabled] add lumenfuchs-dummy.player.purity
tag @a[tag=lumenfuchs-dummy.player.purity_disabled] remove lumenfuchs-dummy.player.purity_disabled

# Enable setting
function lumenfuchs-dummy:settings/utils/toggle_boolean { id: "purity", value: 321, name: "Purity" }