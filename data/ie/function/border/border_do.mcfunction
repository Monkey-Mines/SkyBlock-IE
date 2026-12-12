$execute in minecraft:overworld run worldborder set $(size) $(time)
$execute in minecraft:the_nether run worldborder set $(size) $(time)
$execute in minecraft:the_end run worldborder set $(size) $(time)

# Cut the border size in half for display purposes
scoreboard players operation .BorderSizeHalf ie_config = .BorderSize ie_config
scoreboard players operation .BorderSizeHalf ie_config /= #2 ie_const

# Copy border size into storage ie:borderdisplay
execute store result storage ie:borderdisplay border_size int 1 run scoreboard players get .BorderSizeHalf ie_config

# 3. Run the single macro function
function ie:display/apply_border_display with storage ie:borderdisplay