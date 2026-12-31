execute unless score #CONFIG descent_void_arena_lines_active matches 1 run tellraw @s "Void Arena Lines enabled."
execute unless score #CONFIG descent_void_arena_lines_active matches 1 run return run scoreboard players set #CONFIG descent_void_arena_lines_active 1
scoreboard players set #CONFIG descent_void_arena_lines_active 0
tellraw @s "Void Arena Lines disabled."