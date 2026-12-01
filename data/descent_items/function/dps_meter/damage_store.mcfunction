scoreboard players operation @s descent_dps_temp = @s descent_dps_total_damage
scoreboard players operation @s descent_dps_temp /= @s descent_dps_timer
execute store result storage descent:dps dps float 2 run scoreboard players get @s descent_dps_temp