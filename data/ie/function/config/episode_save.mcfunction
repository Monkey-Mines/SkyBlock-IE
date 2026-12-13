scoreboard players operation .OldMins ie_config = .EpisodeMins ie_config

$scoreboard players set .EpisodeNumber ie_config $(ep_num)
$scoreboard players set .EpisodeMins ie_config $(ep_mins)
$scoreboard players set .ToggleEpisode1MinWarning ie_config $(w1)
$scoreboard players set .ToggleEpisode5MinWarning ie_config $(w5)
$scoreboard players set .ToggleEpisode10MinWarning ie_config $(w10)
$scoreboard players set .ToggleEpisode15MinWarning ie_config $(w15)

execute unless score .EpisodeMins ie_config = .OldMins ie_config run function ie:episode/mins_to_ticks
execute unless score .EpisodeNumber ie_config matches 1 run tellraw @s {"text":"Episode settings saved!","color":"green"}