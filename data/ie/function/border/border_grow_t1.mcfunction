# Calculate the new border size (and make sure it's an odd number)
execute store result score .BorderSize ie_config run worldborder get
scoreboard players operation .BorderSize ie_config += .BorderGrow_T1 ie_config
scoreboard players operation .BorderSize ie_config /= #2 ie_const
scoreboard players operation .BorderSize ie_config *= #2 ie_const
scoreboard players operation .BorderSize ie_config += #1 ie_const

# Calculate the border move speed
scoreboard players operation .DoMoveSpeed ie_config = .BorderMoveSpeed ie_config
scoreboard players operation .DoMoveSpeed ie_config *= #20 ie_const

# Store the new border size and move speed in storage for use in the border_do function
execute store result storage ie:border size int 1 run scoreboard players get .BorderSize ie_config
execute store result storage ie:border time int 1 run scoreboard players get .DoMoveSpeed ie_config

# Announce the new achievement to all players
title @a title {"bold":true,"color":"gold","text":"New Achievement!"}
title @a subtitle [{"bold":true,"color":"red","italic":true,"selector":"@s"},{"color":"red","italic":true,"text":" Got a Tier 1 Advancement"}]

# Do the thing
function ie:border/border_do with storage ie:border

playsound minecraft:block.beacon.activate record @a ~ ~ ~ 10000 1