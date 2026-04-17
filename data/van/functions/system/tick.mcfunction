# Handle global UUID assignment for players without one sequentially
execute as @a unless score @s uid matches 1.. run function van:system/uid_assign

# Handle cooldowns for active items
scoreboard players remove @a[scores={gob_cooldown=1..}] gob_cooldown 1
scoreboard players remove @a[scores={ea_cooldown=1..}] ea_cooldown 1

# Execute Ea specific ticking behaviour for the user
execute as @a[tag=ea_user] at @s run function van:skill/ea/tick

# Reset click tracker globally to prevent issues
scoreboard players reset @a[scores={nothing=1..}] nothing
