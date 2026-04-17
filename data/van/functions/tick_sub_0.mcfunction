execute as @s[scores={hello_there=1}] run playsound minecraft:entity.illusioner.prepare_mirror ambient @a ~ ~ ~ 2
execute as @s[scores={hello_there=1..20}] rotated as @e[tag=noble,sort=nearest,limit=1] run tp ~ ~ ~
execute as @s[scores={hello_there=1..30}] positioned ^ ^1.6 ^ run function van:weapons/gob/portal_particle
execute as @s[scores={hello_there=35..}] run setblock ~ ~ ~ air
execute as @s[scores={hello_there=35..}] run kill @s