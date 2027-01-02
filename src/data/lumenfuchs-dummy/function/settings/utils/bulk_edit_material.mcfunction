## * AydenTFoxx @ 2025-01-31 .. 2027-01-01
## * 
## * Updates all of the Dummy's materials to the given value.


## Update data
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).head set value $(material)
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).torso set value $(material)

$data modify storage lumenfuchs-dummy:flags dummy.$(setting).left_arm set value $(material)
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).right_arm set value $(material)

$data modify storage lumenfuchs-dummy:flags dummy.$(setting).left_leg set value $(material)
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).right_leg set value $(material)

## Update DummyLib
function lumenfuchs-dummy:core/utils/update_config