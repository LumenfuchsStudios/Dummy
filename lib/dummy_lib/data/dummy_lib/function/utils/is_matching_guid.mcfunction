## * AydenTFoxx @ 2025-01-15 .. 2026-12-29
## * 
## * Evaluates if a limb's GUID is the same as the dummy entity's.

##? RETURN (IF @s c.guid EQUALS @n[type=dummy, r=2] c.guid)


return run execute if score @s c.guid = @n[type=interaction, tag=dummy_lib.entity, distance=..2] c.guid