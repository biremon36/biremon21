# Add distance tracking to prevent infinite loops
scoreboard players add @s raycast_dist 1
execute if score @s raycast_dist matches 100.. run scoreboard players set @s raycast_dist 0
execute if score @s raycast_dist matches 100.. run return 0

# Check hit
execute if block ~ ~ ~ #permeable positioned ^ ^ ^0.5 run function van:raycast

# Hit Entity check (Exclude shooter via UUID)
execute as @e[type=!item_display,type=!marker,distance=..1.5,limit=1] unless score @s uid = @p uid run summon marker ~ ~ ~ {Tags:["target"]}

# Complete raycast
execute unless block ~ ~ ~ #permeable run scoreboard players set @s raycast_dist 0
execute as @e[type=!item_display,type=!marker,distance=..1.5,limit=1] unless score @s uid = @p uid run scoreboard players set @s raycast_dist 0
