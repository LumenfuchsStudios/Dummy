## * AydenTFoxx @ 2026-12-11 .. 2026-12-31
## * 
## * Applies effects to the user when increasing or decreasing Purity.


## Ignore if Purity is disabled
execute if data storage lumenfuchs-dummy:flags { dummy: { lock_purity: true } } run return fail


## POSITIVE
execute if score @s lumenfuchs-dummy.purity matches 6 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.6", "fallback": "You feel the darkness recede around you..." }
execute if score @s lumenfuchs-dummy.purity matches 20 run title @s actionbar { "translate": "lumenfuchs-dummy.purity.20", "fallback": "The shadows can no longer hurt you.", "color": "gold" }

execute if score @s lumenfuchs-dummy.purity matches 20 run return run function lumenfuchs-dummy:entity/dummy/utils/purity/max


## NEGATIVE
execute if score @s lumenfuchs-dummy.purity matches -3 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m3", "fallback": "You feel a chill down your spine...", "color": "red" }
execute if score @s lumenfuchs-dummy.purity matches -6 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m6", "fallback": "Unholy voices echo around you...", "color": "red" }
execute if score @s lumenfuchs-dummy.purity matches -9 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m9", "fallback": "You feel your sins crawling on your back.", "color": "red" }
execute if score @s lumenfuchs-dummy.purity matches -16 run return run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m16", "fallback": "The Gods do not approve your choices.", "color": "dark_red" }
execute if score @s lumenfuchs-dummy.purity matches -20 run title @s actionbar { "translate": "lumenfuchs-dummy.purity.m20", "fallback": "You are one with the darkness of this world.", "color": "gold" }

effect give @s[scores={ lumenfuchs-dummy.purity=-16 }] blindness 8
effect give @s[scores={ lumenfuchs-dummy.purity=-16 }] nausea 8

effect give @s[scores={ lumenfuchs-dummy.purity=-20 }] darkness 12
effect give @s[scores={ lumenfuchs-dummy.purity=-20 }] unluck 20

execute if score @s lumenfuchs-dummy.purity matches -20 run return run function lumenfuchs-dummy:entity/dummy/utils/purity/min