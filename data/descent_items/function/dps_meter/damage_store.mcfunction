scoreboard players set @s descent_numerical_constant 20
scoreboard players operation @s descent_dps_temp = @s descent_dps_total_damage
scoreboard players operation @s descent_dps_temp *= @s descent_numerical_constant
scoreboard players operation @s descent_dps_temp /= @s descent_dps_timer
execute store result storage descent:dps dps float 0.1 run scoreboard players get @s descent_dps_temp