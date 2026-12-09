# Reset temp score
scoreboard players reset HeldVersion sbie_book_ver

# Hotbar (0-8)
execute if items entity @s container.0 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:0b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.1 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:1b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.2 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:2b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.3 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:3b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.4 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:4b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.5 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:5b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.6 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:6b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.7 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:7b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.8 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:8b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

# Main Inventory (9-35)
execute if items entity @s container.9 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:9b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.10 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:10b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.11 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:11b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.12 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:12b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.13 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:13b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.14 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:14b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.15 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:15b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.16 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:16b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.17 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:17b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.18 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:18b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.19 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:19b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.20 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:20b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.21 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:21b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.22 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:22b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.23 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:23b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.24 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:24b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.25 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:25b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.26 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:26b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.27 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:27b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.28 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:28b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.29 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:29b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.30 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:30b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.31 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:31b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.32 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:32b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.33 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:33b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.34 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:34b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s container.35 written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:35b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace

execute if items entity @s weapon.offhand written_book[custom_data] store result score HeldVersion sbie_book_ver run data get entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".book_ver
execute if score HeldVersion sbie_book_ver < CurrentVersion sbie_book_ver run return run function sbie:admin/command_book_replace