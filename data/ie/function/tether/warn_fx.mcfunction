# Gives a subtle screen distortion without particles or HUD icon
execute unless entity @s[nbt={active_effects:[{id:"minecraft:darkness"}]}] run effect give @s minecraft:darkness 5 0 true

# Optional: displays a red warning above the hotbar
title @s actionbar {"text":"⚠ Tether stretching! Move closer!","color":"red"}
