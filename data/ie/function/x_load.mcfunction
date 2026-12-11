# ------------ TRIGGERS ------------
scoreboard objectives add CommandBook trigger
scoreboard objectives add ie_book_ver dummy
scoreboard objectives add ie_zreload trigger
scoreboard objectives add ie_exit minecraft.custom:minecraft.leave_game
scoreboard objectives add ie_timers dummy
scoreboard objectives add ie_episode_timer dummy
scoreboard objectives add ie_episode_num dummy
scoreboard objectives add ie_advancement_count dummy
scoreboard objectives add ie_death_count deathCount {"text":"DEATHS","color":"yellow","bold":true}
scoreboard objectives add ie_death_trigger deathCount
scoreboard objectives add ie_hp health
scoreboard objectives add ie_score_display dummy {"text":"SKYBLOCK BROS","color":"yellow","bold":true}
scoreboard objectives add ie_config dummy {"text":"CONFIGURATION","color":"yellow","bold":true}
scoreboard objectives add ie_border_locks dummy

# CHANGE THIS
scoreboard objectives add ie_prev dummy

#20 ticks=1s, 60 secs=1m, 1200 ticks=1m
scoreboard objectives add ie_const dummy
scoreboard players set #0 ie_const 0
scoreboard players set #10 ie_const 10
scoreboard players set #20 ie_const 20
scoreboard players set #60 ie_const 60
scoreboard players set #1200 ie_const 1200

team add ie

function ie:admin/command_book_give

tellraw @a {"color":"aqua","bold":true,"text":"SkyBlock Bros: Infinite Epansion Datapack Loaded!"}

# ------------ INITIALIZATION CHECK ------------
execute unless score Initialized ie_const matches 1 run tellraw @a {"text":"------------------------------"}
execute unless score Initialized ie_const matches 1 run tellraw @a [{"color":"yellow","italic":true,"text":"Would you like to run the initialization now? "},{"color":"red","italic":true,"text":"(OP Required)"}]
execute unless score Initialized ie_const matches 1 run tellraw @a {"bold":true,"click_event":{"action":"run_command","command":"function ie:admin/initialize"},"color":"green","text":"[INITIALIZE]"}
