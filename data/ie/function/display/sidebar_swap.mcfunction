execute as @a[scores={ie_sidebar_swap=1}] run scoreboard objectives setdisplay sidebar ie_score_display
execute as @a[scores={ie_sidebar_swap=2}] run scoreboard objectives setdisplay sidebar ie_config
execute as @a[scores={ie_sidebar_swap=3}] run scoreboard objectives setdisplay sidebar ie_border_locks
execute as @a[scores={ie_sidebar_swap=4}] run scoreboard objectives setdisplay sidebar ie_timers

trigger ie_sidebar_swap set 0

scoreboard players reset @s ie_sidebar_swap