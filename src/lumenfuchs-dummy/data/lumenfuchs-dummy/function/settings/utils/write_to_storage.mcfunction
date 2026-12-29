## * AydenTFoxx @ 2025-01-18 .. 2026-12-29
## * 
## * Writes a Settings Book's data to its respective setting's value.


# Fail if player is not holding the correct Settings Book
$execute unless data entity @s SelectedItem.components.minecraft:custom_data."lumenfuchs-dummy.settings_dummy"{ setting: $(setting) } \
		run return run tellraw @s { "translate": "lumenfuchs-dummy.settings.confirm_edit_fail_book", "fallback": "Please hold the %s book for saving this setting!", "color": "red", "with": [ { "text": "dummy.$(setting)", "color": "gray" } ] }


# Write to storage
$data modify storage lumenfuchs-dummy:flags dummy.$(setting) set from entity @s SelectedItem.components.minecraft:writable_book_content.pages[0].raw

# Display message feedback
$tellraw @s [ \
	{ \
		"translate": "lumenfuchs-dummy.settings.confirm_edit_success", \
		"fallback": "# Set %s to %s.", \
		"color": "green", \
		"with": [ \
			{ "text": "dummy.$(setting)", "color": "gray" }, \
			{ "storage": "lumenfuchs-dummy:flags", "nbt": "dummy.$(setting)", "color": "aqua" } \
		] \
	} \
]


# Update DummyLib config
data modify storage dummy_lib:config dummy set from storage lumenfuchs-dummy:flags dummy

# Reset materials
execute as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_hurt] at @s run function dummy_lib:utils/reset_material
execute as @e[type=interaction, tag=dummy_lib.entity, tag=!dummy_lib.dummy.is_hurt] at @s run function dummy_lib:utils/reset_material


# Remove book
item modify entity @s weapon.mainhand lumenfuchs-dummy:remove_book