# Check if this advancement has already been claimed globally
execute if score trade_master ie_border_locks matches 1.. run return 0

# Lock it globally so it can never fire again
scoreboard players set trade_master ie_border_locks 1

# Expand the border
function ie:border/border_grow_t3