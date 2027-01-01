execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"obsidian_charm"}] run effect give @s minecraft:fire_resistance 1 0
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"seraph_feather"}] run effect give @s minecraft:slow_falling 1 0
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"charm_of_life"}] run effect give @s minecraft:health_boost 1 1
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"philosopher_stone"}] run effect give @s minecraft:regeneration 1 0
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"dweller_cloak"}] run function descent_items:accessories/dweller_cloak_use
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"fencer_resolve"}] if score @s descent_parry_effect matches 1 run effect give @s minecraft:resistance 3 0
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"fencer_pride"}] if score @s descent_parry_effect matches 1 run effect give @s minecraft:strength 3 0
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"fencer_agility"}] if score @s descent_parry_effect matches 1 run effect give @s minecraft:speed 3
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"steel_stance"}] if score @s descent_parry_effect matches 1 run function descent_items:accessories/steel_stance/parry_land
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"bottled_echo"}] if score @s descent_parry_effect matches 1 if score @s descent_bottled_echo_cooldown matches 0 run scoreboard players set @s descent_bottled_echo_timer 10
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"bottled_echo"}] if score @s descent_bottled_echo_timer matches 0 run function descent_items:accessories/bottled_echo
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"the_pact"}] if score @s descent_pact_cooldown matches 0 if score @s animosity_health matches ..10 run function descent_items:accessories/pact
execute as @a run execute if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"etzvek"}] run scoreboard players add @s descent_etzvek_cooldown 1
execute as @a run execute if score @s descent_soulbound_respawn_timer matches 1 run function descent_items:cooldown_reset
scoreboard players remove @e[scores={descent_bottled_echo_cooldown=1..}] descent_bottled_echo_cooldown 1
scoreboard players remove @e[scores={descent_bottled_echo_timer=0..}] descent_bottled_echo_timer 1
scoreboard players remove @e[scores={descent_pact_cooldown=1..}] descent_pact_cooldown 1
scoreboard players remove @e[scores={descent_parry_effect=1..}] descent_parry_effect 1
scoreboard players remove @e[scores={descent_voided_scepter_active_timer=1..}] descent_voided_scepter_active_timer 1
scoreboard players add @e[tag=descent_player_rift_marker] descent_rift_marker_timer 1
scoreboard players add @e[tag=descent_player_rift_marker_non_travel] descent_rift_marker_timer 1
execute as @e[scores={descent_rift_marker_timer=100..}] run execute at @s as @n[tag=aj.alien_rift.root,distance=0..2] run function aj:alien_rift/remove/this
execute as @e[scores={descent_rift_marker_timer=100..}] run execute at @s run kill @s
execute at @e[tag=descent_player_rift_marker] run execute as @a[distance=0..1] run function descent_items:rift_items/rift_warp
execute as @a run execute if entity @n[tag=ritual,type=item,sort=random,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"rift_marker"}}}}] if score @s descent_dreamcatcher_cooldown matches 0 if score @s animosity_health matches ..10 if items entity @s descent_items:accessories *[minecraft:custom_data={descent:"dreamcatcher"}] run function descent_items:rift_items/rift_summon_respawn
scoreboard players remove @e[scores={descent_dreamcatcher_cooldown=1..}] descent_dreamcatcher_cooldown 1
scoreboard players remove @e[scores={descent_etzvek_timer=0..}] descent_etzvek_timer 1
execute as @e[scores={descent_etzvek_timer=0}] run function descent_items:accessories/etzvek/remove_post_effects
execute at @e[scores={descent_etzvek_timer=1..}] run particle dust_color_transition{from_color:[0.349,0.388,0.729],to_color:[0.557,0.169,1.000],scale:3.2} ~ ~ ~ 0.143 0.08 0.143 0 4 normal
execute at @e[scores={descent_etzvek_timer=1..}] run execute as @e[nbt=!{Brain:{}},distance=0.01..8] run function descent_items:accessories/etzvek/slowdown
#execute at @e[scores={descent_etzvek_timer=1..}] run execute as @e[distance=0.01..8] run function descent_items:accessories/etzvek/slowdown
execute as @a run execute if score @s descent_order_timer matches 0.. run scoreboard players remove @s descent_order_timer 1
execute as @a run execute if score @s descent_order_timer matches 0 run scoreboard players set @s descent_order_hit_count 0
execute as @a run execute if score @s descent_daze_timer matches 0.. run scoreboard players remove @s descent_daze_timer 1
execute as @a run execute if score @s descent_daze_timer matches 0 run posteffect remove @s descent_post_effects:daze
scoreboard players remove @e[scores={descent_gravesaw_active=1..}] descent_gravesaw_active 1
scoreboard players remove @e[scores={descent_gravesaw_overheat=1..,descent_gravesaw_active=..1}] descent_gravesaw_overheat 1
scoreboard players remove @e[scores={descent_gravesaw_overheat_timer=1..}] descent_gravesaw_overheat_timer 1
execute as @e[scores={descent_gravesaw_overheat=600..}] run execute at @s run function descent_items:weapons/gravesaw/overheat_vfx
scoreboard players set @e[scores={descent_gravesaw_overheat=600..}] descent_gravesaw_overheat_timer 300
scoreboard players set @e[scores={descent_gravesaw_overheat=600..}] descent_gravesaw_overheat 0
#mobs

#echo wisp
execute as @e[tag=descent_echo_wisp_entity] run execute rotated as @s on passengers run rotate @s ~ ~
execute as @e[tag=descent_echo_wisp_model] run execute at @s unless predicate descent_items:echo_wisp_riding run function descent_items:mobs/echo_wisp/die
effect give @e[tag=descent_echo_wisp_entity] minecraft:invisibility infinite 72 true
#execute at @e[tag=descent_echo_wisp_model] run particle minecraft:soul_fire_flame ~ ~-0.2 ~
execute as @e[type=vex,tag=] run function descent_items:mobs/echo_wisp/predicate_check


#cave angels
effect give @e[tag=descent_cave_angel_marker] minecraft:invisibility infinite 72 true
effect give @e[tag=descent_cave_angel_marker] minecraft:water_breathing infinite 72 true
execute as @e[tag=descent_cave_angel_deepslate] run execute at @s unless predicate descent_items:cave_angel_riding run loot spawn ~ ~ ~ loot minecraft:blocks/deepslate
execute as @e[tag=descent_cave_angel_dripstone] run execute at @s unless predicate descent_items:cave_angel_riding run loot spawn ~ ~ ~ loot minecraft:blocks/dripstone_block
execute as @e[tag=descent_cave_angel_stone] run execute at @s unless predicate descent_items:cave_angel_riding run loot spawn ~ ~ ~ loot minecraft:blocks/stone
execute as @e[tag=descent_cave_angel] run execute at @s unless predicate descent_items:cave_angel_riding run loot spawn ~ ~ ~ loot descent_items:mobs/cave_angel
execute as @e[tag=descent_cave_angel] run execute at @s unless predicate descent_items:cave_angel_riding run kill @s
execute as @e[tag=descent_cave_angel_marker,tag=!descent_cave_angel_awake] run execute at @s if entity @p[distance=..8] run function descent_items:mobs/cave_angel/texture_swap_check
execute as @e[tag=descent_cave_angel_awake] run execute at @s unless score @s descent_cave_angel_attack_timer matches 55.. run rotate @s facing entity @p
execute as @e[tag=descent_cave_angel_awake] run execute at @s run execute if entity @p[distance=..16] run scoreboard players add @s descent_cave_angel_attack_timer 1
execute at @e[scores={descent_cave_angel_attack_timer=50}] run playsound angelic_descent:teleport hostile @a ~ ~1 ~ 0.6 1.4
execute as @e[scores={descent_cave_angel_attack_timer=60..}] run function descent_items:mobs/cave_angel/teleport/start
execute as @e[tag=descent_cave_angel_summon_marker] run execute at @s if score @s descent_cave_angel_marker_tick matches 20.. run function descent_items:mobs/cave_angel/cave_angel_marker_check
execute as @a run execute at @s if predicate descent_items:underground run function descent_items:mobs/cave_angel/tick_check
scoreboard players add @e[tag=descent_cave_angel_summon_marker] descent_cave_angel_marker_tick 1


#more weapon stuff
execute as @e[tag=descent_weighted] run execute at @s if predicate descent_items:on_floor run function angelic_descent:weapons/cursed_cleaver/weighted_remove

#triggers
execute as @a[scores={descent_parry_flash_trigger=..-1}] run function descent_items:parry/parry_flash_trigger
execute as @a[scores={descent_parry_flash_trigger=1..}] run function descent_items:parry/parry_flash_trigger

#netherite rapier thingamajig
execute as @a run execute if slots entity @s descent_items:diamond_rapier_item_model_check_and_name run item modify entity @s descent_items:diamond_rapier_item_model_check_and_name descent_items:netherite_rapier_item_model_and_name
execute as @a run execute if slots entity @s descent_items:diamond_rapier_item_model_check run item modify entity @s descent_items:diamond_rapier_item_model_check descent_items:netherite_rapier_item_model

#dps meter
#execute as @e run execute if score @s descent_dps_damage_taken matches 1.. run execute at @s run execute on attacker run scoreboard players operation @s descent_dps_meter += @n descent_dps_damage_taken
#execute as @e run execute if score @s descent_dps_damage_taken matches 1.. run execute at @s run execute on attacker run say hi
#execute as @e run execute if score @s descent_dps_damage_taken matches 1.. run scoreboard players set @s descent_dps_total_damage 0
execute as @a[tag=descent_dps_meter] run execute if score @s descent_dps_meter matches 0 run scoreboard players add @s descent_dps_reset_timer 1
execute as @a[tag=descent_dps_meter] run execute if score @s descent_dps_meter matches 1.. run function descent_items:dps_meter/damage_add
execute as @a[tag=descent_dps_meter] run execute if score @s descent_dps_total_damage matches 1.. run scoreboard players add @s descent_dps_timer 1
execute as @a[tag=descent_dps_meter] run execute if score @s descent_dps_total_damage matches 1.. run function descent_items:dps_meter/damage_store
execute as @a[tag=descent_dps_meter] run execute if score @s descent_dps_reset_timer matches 100.. run function descent_items:dps_meter/reset
title @a[tag=descent_dps_meter] actionbar [{"text":"Dps : "},{"nbt":"dps","storage":"descent:dps"}]


#shield rework
execute as @a[tag=descent_visible_posture] run title @s actionbar {"color":"#DBFFF8","score":{"name":"@s","objective":"descent_posture"}}
execute as @a run execute if score #CONFIG descent_shield_rework_active matches 1 unless score @s descent_posture_using_shield matches 1.. unless score @s descent_posture matches 200.. run scoreboard players add @s descent_posture 1
execute as @a run execute if score #CONFIG descent_shield_rework_active matches 1 if score @s descent_posture matches ..0 run function descent_items:shield_rework/force_disable
execute as @a run execute if score @s descent_posture_using_shield matches 1.. run scoreboard players remove @s descent_posture_using_shield 1

#bash ench
execute as @e run execute if score @s descent_bash_active_timer matches 1.. run scoreboard players remove @s descent_bash_active_timer 1
execute as @e run execute if score @s descent_bash_holding matches 1.. run scoreboard players remove @s descent_bash_holding 1
execute as @a[scores={descent_bash_active_timer=1..}] run execute as @s at @s run execute as @e[distance=0.01..1.2] run damage @s 4 minecraft:player_attack by @n


#divide ench
execute as @e[type=#descent_items:splits,nbt={active_effects:[{id:"minecraft:unluck",amplifier:46b}]},nbt={Size:2}] run kill @s
execute as @e[type=#descent_items:splits,nbt={active_effects:[{id:"minecraft:unluck",amplifier:46b}]},nbt={Size:1}] run kill @s
execute as @e[type=#descent_items:splits,nbt={active_effects:[{id:"minecraft:unluck",amplifier:46b}]},nbt={Size:0}] run kill @s
