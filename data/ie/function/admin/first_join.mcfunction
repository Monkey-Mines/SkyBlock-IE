team join ie @s
tag @s add ie_firstJoin
execute as @s run function ie:admin/command_book_give
scoreboard players set @s ie_deathCount 0
scoreboard players set @s ie_advancement_count 0

tellraw @s [{"bold":true,"color":"aqua","text":"Welcome to SkyBlock Bros: Infinite Expansion!"}]
tellraw @s [{"italic":true,"color":"yellow","text":"Check the Book in your inventory to log donos and activate claimed incentives!"}]