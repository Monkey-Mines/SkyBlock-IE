execute store result storage ie:config border.t1 int 1 run scoreboard players get .BorderGrow_T1 ie_config
execute store result storage ie:config border.t2 int 1 run scoreboard players get .BorderGrow_T2 ie_config
execute store result storage ie:config border.t3 int 1 run scoreboard players get .BorderGrow_T3 ie_config
execute store result storage ie:config border.shrink int 1 run scoreboard players get .BorderShrink ie_config
execute store result storage ie:config border.speed int 1 run scoreboard players get .BorderMoveSpeed ie_config
execute store result storage ie:config border.dist int 1 run scoreboard players get .TetherDistance ie_config

execute if score .ToggleTether ie_config matches 0 run data modify storage ie:config border.tether_on set value "false"
execute if score .ToggleTether ie_config matches 1 run data modify storage ie:config border.tether_on set value "true"

data modify storage ie:config border.dollar set value "$"

function ie:config/dialog_border_show with storage ie:config border

