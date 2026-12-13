# ------------ Scoreboards ------------
#scoreboard objectives add CommandBook trigger
scoreboard objectives add CommandMenu trigger
scoreboard objectives add ie_advancement_count dummy
scoreboard objectives add ie_border_locks dummy
scoreboard objectives add ie_config dummy
scoreboard objectives add ie_const dummy
scoreboard objectives add ie_death_count deathCount
scoreboard objectives add ie_death_trigger deathCount
scoreboard objectives add ie_episode_num dummy
scoreboard objectives add ie_exit minecraft.custom:minecraft.leave_game
scoreboard objectives add ie_hp health
scoreboard objectives add ie_prev dummy
scoreboard objectives add ie_score_display dummy {"text":"SKYBLOCK BROS","color":"yellow","bold":true}
scoreboard objectives add ie_sidebar_swap trigger
scoreboard objectives add ie_tether dummy
scoreboard objectives add ie_timers dummy
scoreboard objectives add ie_zreload trigger

# Set Constants
scoreboard players set #0 ie_const 0
scoreboard players set #1 ie_const 1
scoreboard players set #2 ie_const 2
scoreboard players set #10 ie_const 10
scoreboard players set #20 ie_const 20
scoreboard players set #60 ie_const 60
scoreboard players set #1Min ie_const 1200
scoreboard players set #5Min ie_const 6020
scoreboard players set #10Min ie_const 12020
scoreboard players set #15Min ie_const 18020

team add ie

#function ie:admin/command_book_give

tellraw @a {"color":"aqua","bold":true,"text":"SkyBlock Bros: Infinite Epansion Datapack Loaded!"}

# ------------ INITIALIZATION CHECK ------------
execute unless score #Initialized ie_config matches 1 run tellraw @a {"text":"------------------------------"}
execute unless score #Initialized ie_config matches 1 run tellraw @a [{"color":"yellow","italic":true,"text":"Would you like to run the initialization now? "},{"color":"red","italic":true,"text":"(OP Required)"}]
execute unless score #Initialized ie_config matches 1 run tellraw @a {"bold":true,"click_event":{"action":"run_command","command":"function ie:admin/initialize"},"color":"green","text":"[INITIALIZE]"}