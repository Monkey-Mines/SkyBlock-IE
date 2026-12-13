$dialog show @s {type:"minecraft:multi_action",title:"Border & Tether Settings",inputs:[{type:"minecraft:text",key:"t1",label:"Border Grow T1",initial:"$(t1)"},{type:"minecraft:text",key:"t2",label:"Border Grow T2",initial:"$(t2)"},{type:"minecraft:text",key:"t3",label:"Border Grow T3",initial:"$(t3)"},{type:"minecraft:text",key:"shrink",label:"Border Shrink",initial:"$(shrink)"},{type:"minecraft:text",key:"speed",label:"Border Move Speed",initial:"$(speed)"},{type:"minecraft:text",key:"dist",label:"Tether Distance",initial:"$(dist)"},{type:"minecraft:boolean",key:"tether_on",label:"Enable Tether",initial:$(tether_on),on_true:"1",on_false:"0"}],actions:[{label:"Save",action:{type:"minecraft:dynamic/run_command",template:"function ie:config/border_save {t1:$(dollar)(t1),t2:$(dollar)(t2),t3:$(dollar)(t3),shrink:$(dollar)(shrink),speed:$(dollar)(speed),dist:$(dollar)(dist),tether_on:$(dollar)(tether_on)}"}},{label:"Back",action:{type:"minecraft:run_command",command:"trigger CommandMenu set 1"}}]}


scoreboard players set .ToggleTether ie_config 0
$data modify storage ie:config save_check set value {tether:$(tether_on)}
execute if data storage ie:config save_check{tether:true} run scoreboard players set .ToggleTether ie_config 1

#$tellraw @s {"text":"DEBUG tether_on = $(tether_on)","color":"yellow"}