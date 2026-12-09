# ------------ FIRST JOIN ------------
execute as @a[tag=!sbie_firstJoin] if score Initialized sbie_const matches 1 run function sbie:admin/first_join
execute as @a[scores={sbie_exit=1..}] if score Initialized sbie_const matches 1 run tellraw @s [{"bold":true,"color":"aqua","text":"Welcome back to sbie!"}]
execute as @a[scores={sbie_exit=1..}] run scoreboard players reset @s sbie_exit

# ---------------------------------------
# ------------ COMMAND BOOK -------------
# ---------------------------------------
execute as @a[scores={CommandBook=1..2}] at @s run function sbie:admin/command_book_give
scoreboard players enable @a CommandBook
# Book Replacer
execute as @a if items entity @s container.* written_book[custom_data] run function sbie:admin/command_book_check
execute as @a if items entity @s weapon.offhand written_book[custom_data] run function sbie:admin/command_book_check

# Debug
execute as @a[scores={sbie_zreload=1..}] run reload
scoreboard players reset @a sbie_zreload
scoreboard players enable @a sbie_zreload