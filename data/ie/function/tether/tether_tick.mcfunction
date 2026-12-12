# Reset status flags each tick
scoreboard players set .Warn ie_tether 0
scoreboard players set .Hurt ie_tether 0

# Only run if both tagged players exist and are in the same dimension
execute as @a[tag=ie_Player1,limit=1] at @s if entity @a[tag=ie_Player2,distance=0..] run function ie:tether/check_distance

# Apply visual warning (Darkness + Actionbar warning) when within 10 blocks of the limit
execute if score .Warn ie_tether matches 1.. as @a[tag=ie_Player1] run function ie:tether/warn_fx
execute if score .Warn ie_tether matches 1.. as @a[tag=ie_Player2] run function ie:tether/warn_fx

# Manage the (20ticks/s) damage timer
execute if score .Hurt ie_tether matches 1.. run scoreboard players add .TetherTimer ie_tether 1
execute if score .Hurt ie_tether matches 0 run scoreboard players set .TetherTimer ie_tether 0

# Deal half a heart (1 damage) every (20ticks/s)
execute if score .TetherTimer ie_tether matches 40.. as @a[tag=ie_Player1] run damage @s 1 minecraft:out_of_world
execute if score .TetherTimer ie_tether matches 40.. as @a[tag=ie_Player2] run damage @s 1 minecraft:out_of_world
execute if score .TetherTimer ie_tether matches 40.. run scoreboard players set .TetherTimer ie_tether 0