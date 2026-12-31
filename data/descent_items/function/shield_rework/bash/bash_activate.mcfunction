scoreboard players set @s descent_bash_active_timer 8
scoreboard players set @s descent_bash_cooldown 0
execute at @s run particle minecraft:poof ~ ~ ~ 0.3 0.3 0.3 0.03 15
execute at @s run playsound minecraft:item.spear.lunge_1 hostile @a ~ ~ ~ 1.2 0.6