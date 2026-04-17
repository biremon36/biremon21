# Handle Ea charging logic
scoreboard players add @s ea_t 1

# Execute charge particles
function van:ea_particle

# Release attack
execute if score @s ea_t matches 200.. run function van:ea_last_attack
execute if score @s ea_t matches 200.. run tag @s remove ea_user
execute if score @s ea_t matches 200.. run scoreboard players reset @s ea_t
