# Set cooldown
execute if score @s ea_cooldown matches 1.. run return 0
scoreboard players set @s ea_cooldown 400

# Begin Ea charge
tag @s add ea_user
scoreboard players set @s ea_t 1
function van:beam_sub1
