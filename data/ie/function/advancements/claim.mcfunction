# Check if the {key} advancement has already been claimed globally
$execute if score $(key) ie_border_locks matches 1.. run return 0

# Lock {key} globally so it can never fire again
$scoreboard players set $(key) ie_border_locks 1

# Add a point to the player's advancement count
scoreboard players add @s ie_advancement_count 1

# Expand the border based on which {tier} the advancement is in
$function ie:border/border_grow_t$(tier)