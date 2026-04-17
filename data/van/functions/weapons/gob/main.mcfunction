# Gate of Babylon trigger function
execute if score @s gob_cooldown matches 1.. run return 0

# Set cooldown
scoreboard players set @s gob_cooldown 20

# Play sound
execute at @s run playsound entity.wither.shoot voice @a ~ ~ ~ 2 1

# Summon weapons using item_display
execute rotated as @s positioned ^-1.5 ^1.5 ^2 run summon item_display ~ ~ ~ {Tags:["gob_projectile", "new_gob"], item:{id:"minecraft:golden_sword",Count:1b,tag:{CustomModelData:827373}}}
execute rotated as @s positioned ^1.5 ^1.5 ^2 run summon item_display ~ ~ ~ {Tags:["gob_projectile", "new_gob"], item:{id:"minecraft:golden_sword",Count:1b,tag:{CustomModelData:827373}}}
execute rotated as @s positioned ^0 ^2.5 ^1.5 run summon item_display ~ ~ ~ {Tags:["gob_projectile", "new_gob"], item:{id:"minecraft:golden_sword",Count:1b,tag:{CustomModelData:827373}}}

# Assign ownership UUID to the newly created projectiles so they don't damage the shooter, and set proper initial rotation
execute as @e[type=item_display,tag=new_gob] at @s rotated as @p run tp @s ~ ~ ~ ~ ~
execute as @e[type=item_display,tag=new_gob] run scoreboard players operation @s uid = @p uid
execute as @e[type=item_display,tag=new_gob] run scoreboard players set @s wtf 0
execute as @e[type=item_display,tag=new_gob] run tag @s remove new_gob
