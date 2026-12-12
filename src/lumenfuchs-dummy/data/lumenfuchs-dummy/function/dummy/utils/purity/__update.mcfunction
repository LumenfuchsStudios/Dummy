## * AydenTFoxx @ 2026-12-11
## * 
## * Applies effects to the user when increasing or decreasing Purity.


## POSITIVE
execute if score @s lumenfuchs-dummy.purity matches 6 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.6", "fallback": "You feel the darkness recede around you..." }
execute if score @s lumenfuchs-dummy.purity matches 20 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.20", "fallback": "The shadows can no longer hurt you." }


## NEGATIVE
execute if score @s lumenfuchs-dummy.purity matches -3 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m3", "fallback": "Y" }
execute if score @s lumenfuchs-dummy.purity matches -6 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m6", "fallback": "Y" }
execute if score @s lumenfuchs-dummy.purity matches -9 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m9", "fallback": "Y" }
execute if score @s lumenfuchs-dummy.purity matches -16 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m16", "fallback": "Y" }
execute if score @s lumenfuchs-dummy.purity matches -20 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m20", "fallback": "Y" }