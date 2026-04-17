# Handled in projectile tick
scoreboard players add @s wtf 1

# Move projectile forward along its looking direction
execute positioned ^ ^ ^1.5 run tp @s ~ ~ ~

# Particle trail
particle minecraft:dust 1 0.816 0 1 ~ ~ ~ 0.2 0.2 0.2 0.1 2 normal @a

# Hit detection - Check for entities in radius that do NOT share our UUID
# We remove limit=1 to ensure the projectile doesn't mistakenly try to hit the shooter first and ignore valid targets
execute as @e[type=!item_display,type=!marker,distance=..1.5] unless score @s uid = @e[type=item_display,tag=gob_projectile,sort=nearest,limit=1] uid run damage @s 10 magic
execute as @e[type=!item_display,type=!marker,distance=..1.5] unless score @s uid = @e[type=item_display,tag=gob_projectile,sort=nearest,limit=1] uid run kill @e[type=item_display,tag=gob_projectile,sort=nearest,limit=1]

# Kill on block hit or lifetime expiry
execute unless block ~ ~ ~ #permeable run kill @s
execute if score @s wtf matches 60.. run kill @s
