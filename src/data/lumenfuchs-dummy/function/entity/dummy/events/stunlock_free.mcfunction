setblock ~ ~ ~ fire destroy
execute unless block ~ ~ ~ #fire run setblock ~ ~ ~ air destroy

playsound ambient.nether_wastes.mood hostile @a[distance=..64] ~ ~ ~ 1.0 0.75 0.5
playsound item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 2.0 0.67 0.25