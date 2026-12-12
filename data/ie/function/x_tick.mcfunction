# ------------ FIRST JOIN ------------
execute as @a[tag=!ie_firstJoin] if score Initialized ie_config matches 1 run function ie:admin/first_join
execute as @a[scores={ie_exit=1..}] if score Initialized ie_config matches 1 run tellraw @s [{"bold":true,"color":"aqua","text":"Welcome back to SkyBlock Bros: Infinite Expansion!"}]
execute as @a[scores={ie_exit=1..}] run scoreboard players reset @s ie_exit

# ---------------------------------------
# ------------ WORLD BORDER -------------
# ---------------------------------------
execute as @a[scores={ie_death_trigger=1..}] run function ie:border/border_shrink

# ---------------------------------------
# ----------- PLAYER TETHER -------------
# ---------------------------------------
execute if score .UseTether ie_config matches 1 run function ie:tether/tether_tick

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