scoreboard players set .ToggleEpisodeRecording ie_config 0
scoreboard players set .EpisodeTimer ie_timers 0

tellraw @a [{"color":"gold","bold":true,"text":"End of Episode "},{"color":"gold","bold":true,"score":{"name":".EpisodeNumber","objective":"ie_config"}},{"color":"gold","bold":true,"text":"!"}]

scoreboard players add .EpisodeNumber ie_config 1