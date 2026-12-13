scoreboard players set .BorderGrow_T1 ie_config 10
scoreboard players set .BorderGrow_T2 ie_config 30
scoreboard players set .BorderGrow_T3 ie_config 200
scoreboard players set .BorderShrink ie_config 10
scoreboard players set .BorderMoveSpeed ie_config 5
scoreboard players set .TetherDistance ie_config 100
scoreboard players set .ToggleTether ie_config 0

scoreboard players set .EpisodeNumber ie_config 1
scoreboard players set .EpisodeMins ie_config 60
scoreboard players set .EpisodeTimer ie_timers 0
scoreboard players set .ToggleEpisodeRecording ie_config 0
scoreboard players set .ToggleEpisode1MinWarning ie_config 0
scoreboard players set .ToggleEpisode5MinWarning ie_config 0
scoreboard players set .ToggleEpisode10MinWarning ie_config 1
scoreboard players set .ToggleEpisode15MinWarning ie_config 0

data modify storage ie:config border set value {dollar:"$",t1:0,t2:0,t3:0,shrink:0,speed:0,dist:0,tether_on:false}
data modify storage ie:config ep set value {dollar:"$",ep_num:1,ep_mins:60,w1:"false",w5:"false",w10:"true",w15:"false"}