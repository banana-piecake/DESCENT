execute if score #CONFIG descent_shield_rework_active matches 1 run scoreboard players set @s descent_posture_using_shield 30
advancement revoke @s only descent_items:shield_using
execute if score @s descent_bash_holding matches 1.. run function descent_items:shield_rework/bash/bash_activate