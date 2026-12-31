execute if score @s angelic_descent_maw_of_the_void_cooldown matches 60.. run scoreboard players set @s angelic_descent_maw_of_the_void_dash_timer 11
execute if score @s angelic_descent_maw_of_the_void_cooldown matches 60.. run scoreboard players set @s angelic_descent_maw_of_the_void_cooldown 0
advancement revoke @s only angelic_descent:maw_of_the_void_use
function descent_items:shield_rework/using