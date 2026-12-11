team join ie @s
tag @s add ie_firstJoin
function ie:admin/command_book_give
scoreboard players set @s ie_death_count 0
scoreboard players set @s ie_advancement_count 0

tellraw @s [{"bold":true,"color":"aqua","text":"Welcome to SkyBlock Bros: Infinite Expansion!"}]
tellraw @s [{"italic":true,"color":"yellow","text":"Check the Book in your inventory to do the things!"}]