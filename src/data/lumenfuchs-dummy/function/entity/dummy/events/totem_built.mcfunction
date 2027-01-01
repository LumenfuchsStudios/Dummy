## * AydenTFoxx @ 2025-01-15 .. 2026-12-29
## * 
## * Attempts to summon a Dummy where its totem is built.


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/summon_dummy


# Attempt summoning
execute anchored eyes positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 if function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		run return 1

# Attempt again...
execute anchored eyes positioned ^ ^1 ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 if function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		run return 1

# Yet again...
execute anchored eyes positioned ^ ^-1 ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		positioned ^ ^ ^1 if function lumenfuchs-dummy:entity/dummy/events/totem_summon \
		run return 1

# Give up.
return fail