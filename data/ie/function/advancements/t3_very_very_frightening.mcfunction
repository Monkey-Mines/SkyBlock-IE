# Check if this advancement has already been claimed globally
execute if score very_very_frightening ie_border_locks matches 1.. run return 0

# Lock it globally so it can never fire again
scoreboard players set very_very_frightening ie_border_locks 1

# Expand the border
function ie:border/border_grow_t3