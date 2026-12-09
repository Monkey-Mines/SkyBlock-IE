#-------------------------------
#-------------------------------
#-------------------------------
#-------------------------------
#-------------------------------
scoreboard players set CurrentVersion ie_book_ver 1

give @s written_book[written_book_content={title:"SkyBlock IE Control",author:"WildWest_Dan",pages:[{"text":" ie Control Book\n----------------\n"}]}]

tellraw @s {"color":"aqua","italic":false,"text":"Your Command Book has been updated!"}

scoreboard players reset @s CommandBook

scoreboard players set sidebarTimer ie_timers 0