# ------------ FIRST JOIN ------------
execute as @a[tag=!ie_firstJoin] if score Initialized ie_const matches 1 run function ie:admin/first_join
execute as @a[scores={ie_exit=1..}] if score Initialized ie_const matches 1 run tellraw @s [{"bold":true,"color":"aqua","text":"Welcome back to ie!"}]
execute as @a[scores={ie_exit=1..}] run scoreboard players reset @s ie_exit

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