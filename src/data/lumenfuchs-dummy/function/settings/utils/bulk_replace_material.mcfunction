## * AydenTFoxx @ 2025-01-31 .. 2027-01-01
## * 
## * Updates all of the Dummy's materials with its respective "_all" flag.


## Update data
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).head set from storage lumenfuchs-dummy:flags dummy.$(setting)_all
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).torso set from storage lumenfuchs-dummy:flags dummy.$(setting)_all

$data modify storage lumenfuchs-dummy:flags dummy.$(setting).left_arm set from storage lumenfuchs-dummy:flags dummy.$(setting)_all
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).right_arm set from storage lumenfuchs-dummy:flags dummy.$(setting)_all

$data modify storage lumenfuchs-dummy:flags dummy.$(setting).left_leg set from storage lumenfuchs-dummy:flags dummy.$(setting)_all
$data modify storage lumenfuchs-dummy:flags dummy.$(setting).right_leg set from storage lumenfuchs-dummy:flags dummy.$(setting)_all

# Remove flag
$data remove storage lumenfuchs-dummy:flags dummy.$(setting)_all


## Update DummyLib
function lumenfuchs-dummy:core/utils/update_config