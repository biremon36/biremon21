# Ea Final Attack (Enuma Elish) - Massive AoE damage without lagging the server with creepers
particle explosion_emitter ~ ~ ~ 30 5 30 1 100 force @a
playsound entity.generic.explode block @a ~ ~ ~ 10 0.5

# Deal massive damage to all non-player entities in a 50 block radius, EXCLUDING the caster (via UID match)
execute as @e[type=!item_display,type=!marker,distance=..50] unless score @s uid = @p[tag=ea_user,limit=1] uid run damage @s 1000 magic

# Reset time/environment effects
time set day
weather clear
