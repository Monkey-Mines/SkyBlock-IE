# Get Player 1 coordinates
execute store result score .x1 ie_tether run data get entity @s Pos[0]
execute store result score .y1 ie_tether run data get entity @s Pos[1]
execute store result score .z1 ie_tether run data get entity @s Pos[2]

# Get Player 2 coordinates
execute as @a[tag=ie_Player2,limit=1] store result score .x2 ie_tether run data get entity @s Pos[0]
execute as @a[tag=ie_Player2,limit=1] store result score .y2 ie_tether run data get entity @s Pos[1]
execute as @a[tag=ie_Player2,limit=1] store result score .z2 ie_tether run data get entity @s Pos[2]

# Calculate differences (dx, dy, dz)
scoreboard players operation .dx ie_tether = .x1 ie_tether
scoreboard players operation .dx ie_tether -= .x2 ie_tether

#scoreboard players operation .dy ie_tether = .y1 ie_tether
#scoreboard players operation .dy ie_tether -= .y2 ie_tether

scoreboard players operation .dz ie_tether = .z1 ie_tether
scoreboard players operation .dz ie_tether -= .z2 ie_tether

# Square each difference and sum them into #dist_sq
scoreboard players operation .dx ie_tether *= .dx ie_tether
#scoreboard players operation .dy ie_tether *= .dy ie_tether
scoreboard players operation .dz ie_tether *= .dz ie_tether

scoreboard players operation .dist_sq ie_tether = .dx ie_tether
#scoreboard players operation .dist_sq ie_tether += .dy ie_tether
scoreboard players operation .dist_sq ie_tether += .dz ie_tether

# Calculate Damage Threshold Squared: (.TetherDistance)^2
scoreboard players operation .Hurt_thresh ie_tether = .TetherDistance ie_config
scoreboard players operation .Hurt_thresh ie_tether *= .Hurt_thresh ie_tether

# Calculate Warning Threshold Squared: (.TetherDistance - 10)^2
scoreboard players operation .Warn_thresh ie_tether = .TetherDistance ie_config
scoreboard players operation .Warn_thresh ie_tether -= #10 ie_const

# Prevent negative values from becoming positive when squared if tether_distance < 10
execute if score .Warn_thresh ie_tether matches ..-1 run scoreboard players set .Warn_thresh ie_tether 0
scoreboard players operation .Warn_thresh ie_tether *= .Warn_thresh ie_tether

# Set flags if thresholds are crossed
execute if score .dist_sq ie_tether >= .Warn_thresh ie_tether run scoreboard players set .Warn ie_tether 1
execute if score .dist_sq ie_tether >= .Hurt_thresh ie_tether run scoreboard players set .Hurt ie_tether 1
