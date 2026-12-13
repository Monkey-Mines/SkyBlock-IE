scoreboard players operation #EpisodeTicks ie_config = .EpisodeMins ie_config
scoreboard players operation #EpisodeTicks ie_config *= #1Min ie_const

scoreboard players operation #Episode1MinWarning ie_config = #EpisodeTicks ie_config
scoreboard players operation #Episode1MinWarning ie_config -= #1Min ie_const

scoreboard players operation #Episode5MinWarning ie_config = #EpisodeTicks ie_config
scoreboard players operation #Episode5MinWarning ie_config -= #5Min ie_const

scoreboard players operation #Episode10MinWarning ie_config = #EpisodeTicks ie_config
scoreboard players operation #Episode10MinWarning ie_config -= #10Min ie_const

scoreboard players operation #Episode15MinWarning ie_config = #EpisodeTicks ie_config
scoreboard players operation #Episode15MinWarning ie_config -= #15Min ie_const