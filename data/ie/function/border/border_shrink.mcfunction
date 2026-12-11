execute as @a[scores={ie_death_trigger=1..}] run scoreboard players reset @s ie_death_trigger
scoreboard players operation .BorderSize ie_config -= #10 ie_const
execute store result storage ie:border size int 1 run scoreboard players get .BorderSize ie_config
execute store result storage ie:border time int 1 run scoreboard players get #10 ie_const

title @a title {"bold":true,"color":"red","text":"A champion has fallen!"}
title @a subtitle [{"bold":false,"color":"gold","italic":true,"selector":"@s"},{"color":"gold","italic":true,"bold":false,"text":" died & shrank the border by 10 blocks!"}]

function ie:border/border_do with storage ie:border