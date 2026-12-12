# Reset the trigger right away
execute as @a[scores={ie_death_trigger=1..}] run scoreboard players reset @s ie_death_trigger

# Calculate the amount to shrink the border by
scoreboard players operation .TempShrink ie_config = @s ie_death_count
scoreboard players operation .TempShrink ie_config *= #10 ie_const

# Shrink the border by the calculated amount (don't let it get below 7 blocks)
scoreboard players operation .BorderSize ie_config -= .TempShrink ie_config

# Minimum border size
execute if score .BorderSize ie_config matches ..6 run scoreboard players set .BorderSize ie_config 7
# Maximum shrink size
execute if score .TempShrink ie_config matches 25.. run scoreboard players set .TempShrink ie_config 25

# Calculate the border move speed
scoreboard players operation .DoMoveSpeed ie_config = .BorderMoveSpeed ie_config
scoreboard players operation .DoMoveSpeed ie_config *= #20 ie_const

# Set the border size and time in storage for the border_do function to use
execute store result storage ie:border size int 1 run scoreboard players get .BorderSize ie_config
execute store result storage ie:border time int 1 run scoreboard players get .DoMoveSpeed ie_config

# Announce the border shrink to all players
title @a title {"bold":true,"color":"red","text":"A champion has fallen!"}
execute if score .BorderSize ie_config matches ..7 run title @a subtitle [{"bold":false,"color":"gold","italic":true,"selector":"@s"},{"color":"gold","italic":true,"text":" died & shrank the border back to minimum!"}]
execute if score .BorderSize ie_config matches 8.. run title @a subtitle [{"bold":false,"color":"gold","italic":true,"selector":"@s"},{"color":"gold","italic":true,"text":" died & shrank the border by "},{"color":"red","score":{"name":".TempShrink","objective":"ie_config"}},{"color":"gold","text":" blocks!"}]

# Do the thing
function ie:border/border_do with storage ie:border

playsound minecraft:entity.lightning_bolt.thunder record @a ~ ~ ~ 10000 1.0