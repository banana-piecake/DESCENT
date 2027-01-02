execute at @s run execute at @e[type=item,tag=!ritual,distance=..12] run particle dust_color_transition{from_color:[0.663,0.290,0.851],to_color:[0.424,0.165,0.871],scale:2.4} ~ ~0.2 ~ 0.1 0.1 0.1 0 3 normal
execute at @s run playsound minecraft:item.chorus_fruit.teleport hostile @a ~ ~1 ~ 2 1.2
execute at @s run tp @e[type=item,tag=!ritual,distance=..12] @s