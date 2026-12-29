## * AydenTFoxx @ 2025-01-15 .. 2026-12-27
## * 
## * Attempts to summon a Dummy where its totem is built.


# Revoke trigger
advancement revoke @s only lumenfuchs-dummy:internal/summon_dummy


# Attempt summoning
execute anchored eyes positioned ^ ^ ^1 unless function lumenfuchs-dummy:dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:dummy/events/totem_summon \
		positioned ^ ^ ^1 unless function lumenfuchs-dummy:dummy/events/totem_summon \
		positioned ^ ^ ^1 run function lumenfuchs-dummy:dummy/events/totem_summon