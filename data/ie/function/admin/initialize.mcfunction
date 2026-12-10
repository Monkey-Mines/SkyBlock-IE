# Scoreboard Setup
scoreboard objectives setdisplay list ie_hp
scoreboard players set @a ie_deathCount 0
scoreboard players set Initialized ie_const 1

# ---------------------------------------
# ------------ WORLD BORDER -------------
# ---------------------------------------
worldborder center 0 0
worldborder damage amount 0
tellraw @a {"color":"aqua","italic":false,"text":"World Border Incoming!"}
# Border diameter shrink after 30 seconds
worldborder set 500 30
scoreboard players set BorderAddAmount ie_config 100
scoreboard players set BorderShrinkAmount ie_config 10

# ---------------------------------------
# --------- DISPLAY SCOREBOARD ----------
# ---------------------------------------
   # Preset
scoreboard players set .BorderSize ie_prev -1
scoreboard players set .DanAdv ie_prev -1
scoreboard players set .KuyaAdv ie_prev -1
scoreboard players set .DanDeaths ie_prev -1
scoreboard players set .KuyaDeaths ie_prev -1
scoreboard players add .BorderSize ie_border_size 250
scoreboard players add WildWest_Dan ie_advancements 0
scoreboard players add Kuya_BTB ie_advancements 0
scoreboard players add WildWest_Dan ie_deaths 0
scoreboard players add Kuya_BTB ie_deaths 0
   # Hide Scores from Lines
scoreboard players display numberformat .Subtitle1 ie_score_display blank
scoreboard players display numberformat .Subtitle2 ie_score_display blank
scoreboard players display numberformat .Subtitle3 ie_score_display blank
   # Set Line order
scoreboard players set .Subtitle1 ie_score_display 5000000
scoreboard players set .BorderSize ie_score_display 250
scoreboard players set .Subtitle2 ie_score_display 100
scoreboard players set .DanAdv ie_score_display 30
scoreboard players set .KuyaAdv ie_score_display 25
scoreboard players set .CamAdv ie_score_display 20
scoreboard players set .Subtitle3 ie_score_display 15
scoreboard players set .DanDeaths ie_score_display 10
scoreboard players set .KuyaDeaths ie_score_display 5
scoreboard players set .CamDeaths ie_score_display 1
   # Decorate Lines
scoreboard players display name .Subtitle1 ie_score_display {"text":"--Infinite Expansion--","color":"red"}
scoreboard players display name .Subtitle2 ie_score_display {"text":"-----Advancements-----","color":"red"}
scoreboard players display name .Subtitle3 ie_score_display {"text":"--------Deaths--------","color":"red"}
