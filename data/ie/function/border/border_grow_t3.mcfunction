scoreboard players operation .BorderSize ie_config += .BorderGrow_T3 ie_config
execute store result storage ie:border size int 1 run scoreboard players get .BorderSize ie_config
execute store result storage ie:border time int 1 run scoreboard players get .BorderMoveSpeed_t3 ie_config

title @a title {"bold":true,"color":"gold","text":"New Achievement!"}
title @a subtitle [{"bold":false,"color":"red","italic":true,"selector":"@s"},{"color":"red","italic":true,"text":" Got a Tier 3 Advancement"}]

function ie:border/border_do with storage ie:border