# 1. Sync cached scores so this doesn't re-trigger next tick
scoreboard players operation .BorderSize ie_prev = .BorderSize ie_border_size
scoreboard players operation .DanAdv ie_prev = WildWest_Dan ie_advancements
scoreboard players operation .KuyaAdv ie_prev = Kuya_BTB ie_advancements
scoreboard players operation .DanDeaths ie_prev = WildWest_Dan ie_deaths
scoreboard players operation .KuyaDeaths ie_prev = Kuya_BTB ie_deaths
#DEBUG#
scoreboard players operation .CamAdv ie_prev = Dan_Cam ie_advancements
scoreboard players operation .CamDeaths ie_prev = Dan_Cam ie_deaths

# 2. Copy all 5 scores into storage ie:display
execute store result storage ie:display border_size int 1 run scoreboard players get .BorderSize ie_border_size
execute store result storage ie:display dan_adv int 1 run scoreboard players get WildWest_Dan ie_advancements
execute store result storage ie:display kuya_adv int 1 run scoreboard players get Kuya_BTB ie_advancements
execute store result storage ie:display dan_deaths int 1 run scoreboard players get WildWest_Dan ie_deaths
execute store result storage ie:display kuya_deaths int 1 run scoreboard players get Kuya_BTB ie_deaths
#DEBUG#
execute store result storage ie:display cam_adv int 1 run scoreboard players get Dan_Cam ie_advancements
execute store result storage ie:display cam_deaths int 1 run scoreboard players get Dan_Cam ie_deaths

# 3. Run the single macro function
function ie:apply_display_lines with storage ie:display
