## Ignore if griefing is disabled
execute unless data storage lumenfuchs-dummy:flags { dummy: { griefing: 1b } } run return fail

## Ignore if paralysed by redstone
execute if block ~ ~ ~ redstone_block run return fail
execute if block ~ ~1 ~ redstone_block run return fail


# Attempt to break Redstone source at feet
execute if block ~ ~ ~ #dummy_lib:redstone_source \
		if predicate c:random/1 \
		run return run function lumenfuchs-dummy:entity/dummy/events/stunlock_free

# Attempt to break Redstone source at head level
execute if block ~ ~1 ~ #dummy_lib:redstone_source \
		if predicate c:random/1 \
		positioned ~ ~1 ~ \
		run return run function lumenfuchs-dummy:entity/dummy/events/stunlock_free