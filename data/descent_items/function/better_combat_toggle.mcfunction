execute unless score #CONFIG descent_config_better_combat matches 1 run tellraw @s "Better Combat presets enabled."
execute unless score #CONFIG descent_config_better_combat matches 1 run return run scoreboard players set #CONFIG descent_config_better_combat 1
scoreboard players set #CONFIG descent_config_better_combat 0
tellraw @s "Better Combat presets disabled."