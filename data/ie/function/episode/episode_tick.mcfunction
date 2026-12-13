#Run Timer
execute if score .ToggleEpisodeRecording ie_config matches 1 run scoreboard players add .EpisodeTimer ie_timers 1

# 15 Min Warning
execute if score .ToggleEpisode15MinWarning ie_config matches 1 if score .EpisodeTimer ie_timers = #Episode15MinWarning ie_config run tellraw @a [{"color":"gold","italic":true,"text":"30 Minutes Remaining!"}]
# 10 Min Warning
execute if score .ToggleEpisode10MinWarning ie_config matches 1 if score .EpisodeTimer ie_timers = #Episode10MinWarning ie_config run tellraw @a [{"color":"gold","italic":true,"text":"10 Minutes Remaining!"}]
# 5 Min Warning
execute if score .ToggleEpisode5MinWarning ie_config matches 1 if score .EpisodeTimer ie_timers = #Episode5MinWarning ie_config run tellraw @a [{"color":"gold","italic":true,"text":"5 Minutes Remaining!"}]
# 1 Min Warning
execute if score .ToggleEpisode1MinWarning ie_config matches 1 if score .EpisodeTimer ie_timers = #Episode1MinWarning ie_config run tellraw @a [{"color":"gold","italic":true,"text":"1 Minute Remaining!"}]

# End Episode
execute if score .EpisodeTimer ie_timers = #EpisodeTicks ie_config run function ie:episode/episode_end