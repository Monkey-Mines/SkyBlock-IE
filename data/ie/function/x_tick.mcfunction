# ------------ FIRST JOIN ------------
execute as @a[tag=!ie_firstJoin] if score #Initialized ie_config matches 1 run function ie:admin/first_join
execute as @a[scores={ie_exit=1..}] if score #Initialized ie_config matches 1 run tellraw @s [{"bold":true,"color":"aqua","text":"Welcome back to SkyBlock Bros: Infinite Expansion!"}]
execute as @a[scores={ie_exit=1..}] run scoreboard players reset @s ie_exit

# ---------------------------------------
# ------------ WORLD BORDER -------------
# ---------------------------------------
execute as @a[scores={ie_death_trigger=1..}] run function ie:border/border_shrink

# ---------------------------------------
# ----------- PLAYER TETHER -------------
# ---------------------------------------
execute if score .ToggleTether ie_config matches 1 run function ie:tether/tether_tick

# ---------------------------------------
# ----------- EPISODE TIMER -------------
# ---------------------------------------
function ie:episode/episode_tick

# ---------------------------------------
# ----------- DISPLAY SCORE -------------
# ---------------------------------------
   # Reset the change flag each tick to prevent multiple scores change in the same tick
scoreboard players set .Dirty ie_prev 0
   # Flag if any live score differs from its cached value
execute unless score WildWest_Dan ie_advancement_count = .DanAdv ie_prev run scoreboard players set .Dirty ie_prev 1
execute unless score Kuya_BTB ie_advancement_count = .KuyaAdv ie_prev run scoreboard players set .Dirty ie_prev 1
execute unless score WildWest_Dan ie_death_count = .DanDeaths ie_prev run scoreboard players set .Dirty ie_prev 1
execute unless score Kuya_BTB ie_death_count = .KuyaDeaths ie_prev run scoreboard players set .Dirty ie_prev 1
#DEBUG#
execute unless score Dan_Cam ie_advancement_count = .CamAdv ie_prev run scoreboard players set .Dirty ie_prev 1
execute unless score Dan_Cam ie_death_count = .CamDeaths ie_prev run scoreboard players set .Dirty ie_prev 1
   # Only run the macro pipeline when something actually changed
execute if score .Dirty ie_prev matches 1 run function ie:display/score_display_update

# ---------------------------------------
# ----------- SIDEBAR SCORE -------------
# ---------------------------------------
execute as @a[scores={ie_sidebar_swap=1..}] run function ie:display/sidebar_swap
scoreboard players enable @a ie_sidebar_swap


scoreboard players enable @a CommandMenu

# ---------------------------------------
# ------------ COMMAND MENU -------------
# ---------------------------------------
execute as @a[scores={CommandMenu=1}] run dialog show @s ie:main_menu
execute as @a[scores={CommandMenu=2}] run function ie:config/dialog_border_open
execute as @a[scores={CommandMenu=3}] run function ie:config/dialog_episode_open
execute as @a[scores={CommandMenu=4}] run function ie:config/dialog_sidebar_open

execute as @a[scores={CommandMenu=11}] run scoreboard objectives setdisplay sidebar ie_score_display
execute as @a[scores={CommandMenu=12}] run scoreboard objectives setdisplay sidebar ie_config
execute as @a[scores={CommandMenu=13}] run scoreboard objectives setdisplay sidebar ie_border_locks
execute as @a[scores={CommandMenu=14}] run scoreboard objectives setdisplay sidebar ie_timers
execute as @a[scores={CommandMenu=15}] run scoreboard objectives setdisplay sidebar

execute as @a[scores={CommandMenu=21}] run scoreboard players set .ToggleEpisodeRecording ie_config 1
execute as @a[scores={CommandMenu=21}] run tellraw @s {"text":"Episode timer started!","color":"green"}
execute as @a[scores={CommandMenu=21}] run scoreboard players set .ToggleEpisodeRecording ie_config 1
execute as @a[scores={CommandMenu=21}] run tellraw @s {"text":"Episode timer started!","color":"green"}
execute as @a[scores={CommandMenu=22}] run scoreboard players set .ToggleEpisodeRecording ie_config 0
execute as @a[scores={CommandMenu=22}] run tellraw @s {"text":"Episode timer paused!","color":"yellow"}
execute as @a[scores={CommandMenu=23}] run scoreboard players set .EpisodeTimer ie_timers 0
execute as @a[scores={CommandMenu=23}] run tellraw @s {"text":"Episode timer reset to 0!","color":"aqua"}


scoreboard players set @a[scores={CommandMenu=1..}] CommandMenu 0
scoreboard players enable @a CommandMenu

# ---------------------------------------
# ------------ COMMAND BOOK -------------
# ---------------------------------------
execute as @a[scores={CommandBook=1..2}] at @s run function ie:admin/command_book_give
scoreboard players enable @a CommandBook
# Book Replacer
execute as @a if items entity @s container.* written_book[custom_data] run function ie:admin/command_book_check
execute as @a if items entity @s weapon.offhand written_book[custom_data] run function ie:admin/command_book_check

# Debug
execute as @a[scores={ie_zreload=1..}] run reload
scoreboard players reset @a ie_zreload
scoreboard players enable @a ie_zreload