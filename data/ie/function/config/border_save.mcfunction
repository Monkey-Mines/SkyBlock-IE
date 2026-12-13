$scoreboard players set .BorderGrow_T1 ie_config $(t1)
$scoreboard players set .BorderGrow_T2 ie_config $(t2)
$scoreboard players set .BorderGrow_T3 ie_config $(t3)
$scoreboard players set .BorderShrink ie_config $(shrink)
$scoreboard players set .BorderMoveSpeed ie_config $(speed)
$scoreboard players set .TetherDistance ie_config $(dist)
$scoreboard players set .ToggleTether ie_config $(tether_on)
tellraw @s {"text":"Border & Tether settings saved!","color":"green"}