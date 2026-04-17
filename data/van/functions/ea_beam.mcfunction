
execute as @e[scores={ea_t=1..200}] at @s run function van:ea_particle
execute as @e[tag=ea_target] run scoreboard players add @s ea_t 1
execute as @e[scores={ea_t=1}] at @s run function van:beam_sub1
execute as @e[scores={ea_t=202}] at @s run function van:ea_last_attack
execute as @e[scores={ea_t=202}] run kill @s