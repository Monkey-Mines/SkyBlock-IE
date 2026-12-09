# ------------ TRIGGERS ------------
   # Public
scoreboard objectives add CommandBook trigger
scoreboard objectives add sbie_book_ver dummy
scoreboard objectives add sbie_bordersize dummy {"text":"World Border Size","color":"dark_red","bold":true}
scoreboard objectives add sbie_zreload trigger
scoreboard objectives add sbie_exit minecraft.custom:minecraft.leave_game
scoreboard objectives add sbie_timers dummy
scoreboard objectives add sbie_episode_timer dummy
scoreboard objectives add sbie_episode_num dummy
scoreboard objectives add sbie_deathCount deathCount {"text":"DEATHS","color":"yellow","bold":true}
scoreboard objectives add sbie_hp health {"text":"DEATHS","color":"yellow","bold":true}

#20 ticks=1s, 60 secs=1m, 1200 ticks=1m
scoreboard objectives add sbie_const dummy
scoreboard players set #0 sbie_const 0
scoreboard players set #20 sbie_const 20
scoreboard players set #60 sbie_const 60
scoreboard players set #1200 sbie_const 1200

function sbie:admin/command_book_give

tellraw @a {"color":"aqua","bold":true,"text":"sbie Datapack Loaded!"}

# ------------ INITIALIZATION CHECK ------------
execute unless score Initialized sbie_const matches 1 run tellraw @a {"text":"------------------------------"}
execute unless score Initialized sbie_const matches 1 run tellraw @a [{"color":"yellow","italic":true,"text":"Would you like to run the initialization now? "},{"color":"red","italic":true,"text":"(OP Required)"}]
execute unless score Initialized sbie_const matches 1 run tellraw @a {"bold":true,"click_event":{"action":"run_command","command":"function sbie:admin/initialize"},"color":"green","text":"[INITIALIZE]"}
