# 1. Sync cached scores so this doesn't re-trigger next tick
scoreboard players operation .BorderSize ie_prev = .BorderSize ie_config
scoreboard players operation .DanAdv ie_prev = WildWest_Dan ie_advancement_count
scoreboard players operation .KuyaAdv ie_prev = Kuya_BTB ie_advancement_count
scoreboard players operation .DanDeaths ie_prev = WildWest_Dan ie_death_count
scoreboard players operation .KuyaDeaths ie_prev = Kuya_BTB ie_death_count
#DEBUG#
scoreboard players operation .CamAdv ie_prev = Dan_Cam ie_advancement_count
scoreboard players operation .CamDeaths ie_prev = Dan_Cam ie_death_count

# 2. Copy all 5 scores into storage ie:display
execute store result storage ie:display border_size int 1 run scoreboard players get .BorderSize ie_config
execute store result storage ie:display dan_adv int 1 run scoreboard players get WildWest_Dan ie_advancement_count
execute store result storage ie:display kuya_adv int 1 run scoreboard players get Kuya_BTB ie_advancement_count
execute store result storage ie:display dan_deaths int 1 run scoreboard players get WildWest_Dan ie_death_count
execute store result storage ie:display kuya_deaths int 1 run scoreboard players get Kuya_BTB ie_death_count
#DEBUG#
execute store result storage ie:display cam_adv int 1 run scoreboard players get Dan_Cam ie_advancement_count
execute store result storage ie:display cam_deaths int 1 run scoreboard players get Dan_Cam ie_death_count

# 3. Run the single macro function
function ie:display/apply_display_lines with storage ie:display
