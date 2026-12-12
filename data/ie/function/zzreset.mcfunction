#scoreboard players reset *
scoreboard objectives remove CommandBook
scoreboard objectives remove ie_advancement_count
scoreboard objectives remove ie_border_locks
scoreboard objectives remove ie_config
scoreboard objectives remove ie_const
scoreboard objectives remove ie_death_count
scoreboard objectives remove ie_death_trigger
scoreboard objectives remove ie_episode_num
scoreboard objectives remove ie_exit
scoreboard objectives remove ie_hp
scoreboard objectives remove ie_prev
scoreboard objectives remove ie_score_display
scoreboard objectives remove ie_sidebar_swap
scoreboard objectives remove ie_tether
scoreboard objectives remove ie_timers
scoreboard objectives remove ie_zreload

advancement revoke @a everything

clear @s written_book[custom_data]

# ------------ Misc ------------
tag @a remove ie_firstJoin
worldborder set 59999968