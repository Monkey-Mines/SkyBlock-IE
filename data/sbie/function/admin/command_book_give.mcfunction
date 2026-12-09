#-------------------------------
#-------------------------------
#-------------------------------
#-------------------------------
#-------------------------------
scoreboard players set CurrentVersion sbie_book_ver 1

give @s written_book[written_book_content={title:"SkyBlock IE Control",author:"WildWest_Dan",pages:[{"text":" SBIE Control Book\n----------------\n"}]}]

tellraw @s {"color":"aqua","italic":false,"text":"Your Command Book has been updated!"}

scoreboard players reset @s CommandBook

scoreboard players set sidebarTimer sbie_timers 0