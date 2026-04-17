# Main tick runner
execute as @a[scores={nothing=1..},nbt={SelectedItem:{tag:{CustomModelData:882}}}] at @s run function van:weapons/gob/main
execute as @a[scores={nothing=1..},nbt={SelectedItem:{tag:{CustomModelData:881}}}] at @s run function van:skill/ea/main

# Raycast tick runner for existing projectiles
execute as @e[type=item_display,tag=gob_projectile] at @s run function van:projectile/gob_tick

# Execute specific ticking behaviours
function van:system/tick
