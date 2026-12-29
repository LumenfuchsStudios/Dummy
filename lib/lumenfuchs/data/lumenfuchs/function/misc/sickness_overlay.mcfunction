## * The voices, man. They just won't shut the heck up.
## *
## * Last modified: December 29th, 2026 (AydenTFoxx)


# Store old num
execute if score @s c.dummy matches -2147483648..2147483647 \
        store result storage lumenfuchs:temp dummy.value int 1 \
        run scoreboard players get @s c.dummy


# Get yap num
execute store result score @s c.dummy run random value 0..100

# Yap
execute if score @s c.dummy matches 10..15 run title @s title { "text": "YNHZRFXN", "color": "red", "bold": true, "obfuscated": true }
execute if score @s c.dummy matches 16..20 run title @s title { "text": "LKRLSLPNL", "color": "red", "bold": true, "obfuscated": true }
execute if score @s c.dummy matches 21..25 run title @s title { "text": "224113", "color": "red", "bold": true, "obfuscated": true }
execute if score @s c.dummy matches 26..30 run title @s title { "text": "STRYLPN", "color": "red", "bold": true, "obfuscated": true }
execute if score @s c.dummy matches 31..35 run title @s title { "text": "THDRJLGMSSTR", "color": "red", "bold": true, "obfuscated": true }
execute if score @s c.dummy matches 36..38 run title @s title { "text": "ENLIGHTENMENT", "color": "red", "bold": true }
execute if score @s c.dummy matches 39..40 run title @s title { "text": "HEAVENS WHY", "color": "red", "bold": true }
execute if score @s c.dummy matches 41..45 run title @s title { "text": "KSFCHSRTLS", "color": "red", "bold": true, "obfuscated": true }
execute if score @s c.dummy matches 46..50 run title @s title { "text": "OVER AND OVER", "color": "red", "bold": true }
execute if score @s c.dummy matches 51..55 run title @s title { "text": "PURITY", "color": "red", "bold": true }
execute if score @s c.dummy matches 56..70 run title @s title { "text": "PURGE", "color": "red", "bold": true }

# Reset num
scoreboard players reset @s c.dummy


# Restore num (if any)
execute unless data storage lumenfuchs:temp dummy run return 0

data modify storage lumenfuchs:temp dummy.objective set value "c.dummy"

function lumenfuchs:misc/set_score with storage lumenfuchs:temp dummy

data remove storage lumenfuchs:temp dummy