execute store result storage ie:config ep.ep_num int 1 run scoreboard players get .EpisodeNumber ie_config
execute store result storage ie:config ep.ep_mins int 1 run scoreboard players get .EpisodeMins ie_config

execute if score .ToggleEpisode1MinWarning ie_config matches 0 run data modify storage ie:config ep.w1 set value "false"
execute if score .ToggleEpisode1MinWarning ie_config matches 1 run data modify storage ie:config ep.w1 set value "true"

execute if score .ToggleEpisode5MinWarning ie_config matches 0 run data modify storage ie:config ep.w5 set value "false"
execute if score .ToggleEpisode5MinWarning ie_config matches 1 run data modify storage ie:config ep.w5 set value "true"

execute if score .ToggleEpisode10MinWarning ie_config matches 0 run data modify storage ie:config ep.w10 set value "false"
execute if score .ToggleEpisode10MinWarning ie_config matches 1 run data modify storage ie:config ep.w10 set value "true"

execute if score .ToggleEpisode15MinWarning ie_config matches 0 run data modify storage ie:config ep.w15 set value "false"
execute if score .ToggleEpisode15MinWarning ie_config matches 1 run data modify storage ie:config ep.w15 set value "true"

function ie:config/dialog_episode_show with storage ie:config ep
