execute as @s[tag=allow_portal_particle] run tag @s add this
execute as @s[tag=allow_portal_particle] run title @s title ""
execute as @s[tag=allow_portal_particle] run title @s subtitle {"text":"Portal Particles Disabled","bold":true,"italic":true,"color":"dark_red"}
execute as @s[tag=allow_portal_particle] run tag @s remove allow_portal_particle
execute as @s[tag=!allow_portal_particle, tag=!this] run title @s title ""
execute as @s[tag=!allow_portal_particle, tag=!this] run title @s subtitle {"text":"Portal Particles Enabled","bold":true,"italic":true,"color":"dark_green"}
execute as @s[tag=!allow_portal_particle, tag=!this] run tag @s add allow_portal_particle
tag @s remove this
