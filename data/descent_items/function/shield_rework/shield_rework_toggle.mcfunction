execute unless score #CONFIG descent_shield_rework_active matches 1 run tellraw @s "Shield Rework enabled."
execute unless score #CONFIG descent_shield_rework_active matches 1 run return run scoreboard players set #CONFIG descent_shield_rework_active 1
scoreboard players set #CONFIG descent_shield_rework_active 0
tellraw @s "Shield Rework disabled."