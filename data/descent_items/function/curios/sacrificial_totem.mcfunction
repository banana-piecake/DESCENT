effect give @s minecraft:instant_damage 1 1
effect give @s minecraft:strength 10 3
effect give @s minecraft:speed 10 3
execute at @s run playsound angelic_descent:fire_woosh hostile @a ~ ~1 ~ 2 0.4
execute at @s run particle minecraft:trial_spawner_detection_ominous ~ ~1 ~ 0.3 0.3 0.3 0.07 15
execute at @s run particle minecraft:trial_spawner_detection ~ ~1 ~ 0.3 0.3 0.3 0.07 15
advancement revoke @s only descent_items:sacrificial_totem