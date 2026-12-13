# Reset the trigger first
scoreboard players reset @s CommandBook
clear @s written_book[custom_data]
#-------------------------------
#-------------------------------
#-------------------------------
#-------------------------------
#-------------------------------
scoreboard players set .BookVersion ie_config 13

give @s written_book[written_book_content={title:"Infinite Expansion Command Blook",author:"WildWest_Dan",pages:[[{"text":" IE Control Book\n----------------\n","color":"blue","bold":true},{"text":"  [DisplayScore]\n","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger ie_sidebar_swap set 1"}},{"text":"      [Config]\n","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger ie_sidebar_swap set 2"}},{"text":"  [BorderLocks]\n","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger ie_sidebar_swap set 3"}},{"text":"      [Timers]\n","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger ie_sidebar_swap set 4"}},{"text":" [Border Config]\n","color":"dark_green","bold":true,"click_event":{"action":"run_command","command":"function ie:config/dialog_border_open"}},{"text":"\n   [Unlock All]\n","color":"dark_red","bold":true,"click_event":{"action":"run_command","command":"function ie:advancements/0_reset_advancements"}},{"text":"\n   [zzResetAll]\n","color":"dark_red","bold":true,"click_event":{"action":"run_command","command":"function ie:zzreset"}},{"text":"\n\n      [RELOAD]","color":"dark_purple","bold":true,"click_event":{"action":"run_command","command":"trigger ie_zreload set 1"}}]]},custom_data={book_ver:13}] 1

tellraw @s {"color":"aqua","italic":false,"text":"Your Command Book has been updated!"}