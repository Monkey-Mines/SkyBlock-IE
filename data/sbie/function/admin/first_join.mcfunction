team join sbie @s
tag @s add sbie_firstJoin
execute as @s run function sbie:admin/command_book_give
scoreboard players set @s sbie_hearts_tracker 10

tellraw @s [{"bold":true,"color":"aqua","text":"Welcome to sbie!"}]
tellraw @s [{"italic":true,"color":"yellow","text":"Check the Book in your inventory to log donos and activate claimed incentives!"}]