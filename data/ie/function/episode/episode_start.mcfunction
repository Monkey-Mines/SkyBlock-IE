execute if score .EpisodeNumber ie_config matches 1 if score .EpisodeTimer ie_timers < #10 ie_const run scoreboard players set .BorderSize ie_config 100

# Store the new border size and move speed in storage for use in the border_do function
execute store result storage ie:border size int 1 run scoreboard players get .BorderSize ie_config
execute store result storage ie:border time int 1 run scoreboard players get .DoMoveSpeed ie_config

# Announce the episode start
title @a title [{"color":"gold","text":"Episode "},{"color":"gold","score":{"name":".EpisodeNumber","objective":"ie_config"}},{"color":"gold","text":" starts now!"}]

# Do the thing
execute if score .EpisodeNumber ie_config matches 1 run function ie:border/border_do with storage ie:border

# Display the correct Scoreboard (just in case)
scoreboard objectives setdisplay sidebar ie_score_display

playsound minecraft:block.beacon.activate record @a ~ ~ ~ 10000 1