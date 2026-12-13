# Scoreboard Setup
scoreboard objectives setdisplay list ie_hp
scoreboard players set @a ie_death_count 0
scoreboard players set #Initialized ie_config 1

# ---------------------------------------
# ------------ WORLD BORDER -------------
# ---------------------------------------
worldborder center 7 7
worldborder damage amount 0
tellraw @a {"color":"aqua","italic":false,"text":"World Border Incoming!"}
# Border diameter set
worldborder set 7
scoreboard players set .BorderSize ie_config 4
scoreboard players display name .BorderSize ie_score_display ["",{"text":"World Border:       ","color":"white"},{"text":"4","color":"green"}]

# ---------------------------------------
# ----------- DEFAULT CONFIGS -----------
# ---------------------------------------
function ie:admin/config_default

# ---------------------------------------
# --------- EPISODE TIMER ----------
# ---------------------------------------
function ie:episode/mins_to_ticks

# ---------------------------------------
# --------- DISPLAY SCOREBOARD ----------
# ---------------------------------------
   # Preset
scoreboard players set .BorderSize ie_prev -1
scoreboard players set .DanAdv ie_prev -1
scoreboard players set .KuyaAdv ie_prev -1
scoreboard players set .DanDeaths ie_prev -1
scoreboard players set .KuyaDeaths ie_prev -1
scoreboard players add WildWest_Dan ie_advancement_count 0
scoreboard players add Kuya_BTB ie_advancement_count 0
scoreboard players add WildWest_Dan ie_death_count 0
scoreboard players add Kuya_BTB ie_death_count 0
   # Hide Scores from Lines
scoreboard players display numberformat .Subtitle1 ie_score_display blank
scoreboard players display numberformat .BorderSize ie_score_display blank
scoreboard players display numberformat .Subtitle2 ie_score_display blank
scoreboard players display numberformat .DanAdv ie_score_display blank
scoreboard players display numberformat .KuyaAdv ie_score_display blank
scoreboard players display numberformat .CamAdv ie_score_display blank
scoreboard players display numberformat .Subtitle3 ie_score_display blank
scoreboard players display numberformat .DanDeaths ie_score_display blank
scoreboard players display numberformat .KuyaDeaths ie_score_display blank
scoreboard players display numberformat .CamDeaths ie_score_display blank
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
scoreboard players display name .Subtitle1 ie_score_display {"text":"-Infinite Expansion-","color":"aqua"}
scoreboard players display name .Subtitle2 ie_score_display {"text":"----Advancements----","color":"aqua"}
scoreboard players display name .Subtitle3 ie_score_display {"text":"-------Deaths-------","color":"aqua"}

function ie:display/score_display_update

scoreboard objectives setdisplay sidebar ie_score_display