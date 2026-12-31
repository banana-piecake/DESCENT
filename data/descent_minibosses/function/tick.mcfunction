#minibosses

#lil fiend miniboss
scoreboard players add @e[tag=lil_fiend_rune_holder] descent_lil_fiend_attack_rune_timer 1
execute as @e[scores={descent_lil_fiend_attack_rune_timer=15}] run function descent_minibosses:lil_fiend/attack_rune_damage
execute as @e[scores={descent_lil_fiend_attack_rune_timer=25..}] run function descent_minibosses:lil_fiend/attack_rune_remove

execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=1}] run execute at @s run execute as @n[tag=aj.lil_fiend.root] run function aj:lil_fiend/animations/walk/play
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=20}] run execute at @s run effect give @s minecraft:slowness 2 255 true
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=20}] run execute at @s run execute as @n[tag=aj.lil_fiend.root] run function aj:lil_fiend/animations/cast/play
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=50}] run execute at @s run function descent_minibosses:lil_fiend/attack_cross
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=60}] run execute at @s run function descent_minibosses:lil_fiend/attack_cross_rotated
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=60}] run execute at @s run execute as @n[tag=aj.lil_fiend.root] run function aj:lil_fiend/animations/walk/play
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=80}] run execute at @s run effect give @s minecraft:slowness 3 255 true
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=80}] run execute at @s run execute as @n[tag=aj.lil_fiend.root] run function aj:lil_fiend/animations/cast/play
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=110}] run execute at @s run function descent_minibosses:lil_fiend/attack_square_one
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=120}] run execute at @s run function descent_minibosses:lil_fiend/attack_square_two
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=130}] run execute at @s run function descent_minibosses:lil_fiend/attack_square_three
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=140}] run execute at @s run function descent_minibosses:lil_fiend/attack_square_four
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=140}] run execute at @s run execute as @n[tag=aj.lil_fiend.root] run function aj:lil_fiend/animations/walk/play
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=180}] run execute at @s run effect give @s minecraft:slowness 3 255 true
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=180}] run execute at @s run execute as @n[tag=aj.lil_fiend.root] run function aj:lil_fiend/animations/cast/play
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=210}] run execute at @s run function descent_minibosses:lil_fiend/attack_star
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=220}] run execute at @s run function descent_minibosses:lil_fiend/attack_square_one_three
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=230}] run execute at @s run function descent_minibosses:lil_fiend/attack_star
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=240}] run execute at @s run function descent_minibosses:lil_fiend/attack_square_two_four
execute as @e[tag=descent_lil_fiend,scores={descent_lil_fiend_attack_timer=241}] run execute at @s run scoreboard players set @s descent_lil_fiend_attack_timer 0

scoreboard players add @e[tag=descent_lil_fiend] descent_lil_fiend_attack_timer 1

execute as @e[tag=descent_lil_fiend] run execute at @s run tp @n[tag=aj.lil_fiend.root] @s
execute as @e[tag=aj.lil_fiend.root] run execute at @s run rotate @s ~ 0
execute as @e[tag=aj.lil_fiend.root] run execute at @s run execute unless entity @n[tag=descent_lil_fiend,distance=0..2] run function aj:lil_fiend/remove/this
scoreboard players add @e[tag=!ritual,type=item,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"pact_from_below"}}}}] descent_pact_from_below_timer 1
execute as @e[scores={descent_pact_from_below_timer=60..},type=item,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"pact_from_below"}}}}] run execute at @s run function descent_minibosses:lil_fiend/summon

effect give @e[tag=descent_lil_fiend] minecraft:fire_resistance infinite 255 true
execute as @e[tag=descent_lil_fiend] run execute at @s if dimension minecraft:the_nether run effect give @s minecraft:resistance infinite 1 false

#stargazer miniboss
execute at @e[tag=aj.stargazer.root] run playsound minecraft:block.enchantment_table.use hostile @a ~ ~ ~ 0.7 0.6
execute at @e[tag=aj.stargazer.root] run particle dust_color_transition{from_color:[0.149,0.086,0.302],to_color:[0.392,0.157,0.510],scale:2.4} ~ ~ ~ 0.3 1 0.3 0 5 normal
execute as @e[scores={aj.slash.frame=35}] run execute at @s run playsound angelic_descent:slash_two hostile @a[distance=0..24] ^ ^1 ^0.4 1.4 1.3
execute as @e[scores={aj.slash.frame=39}] run execute at @s run function descent_minibosses:stargazer/slash_damage
execute as @e[scores={aj.stab.frame=47}] run execute at @s run function descent_minibosses:stargazer/slash_damage
execute as @e[scores={aj.stab.frame=42}] run execute at @s run playsound angelic_descent:slash_one hostile @a[distance=0..24] ^ ^1 ^0.4 1.4 0.65
execute as @e[scores={aj.spin.frame=21}] run execute at @s run playsound minecraft:entity.breeze.idle_air hostile @a[distance=0..24] ~ ~ ~ 2 0
execute as @e[scores={aj.spin.frame=31}] run execute at @s run playsound minecraft:entity.breeze.idle_air hostile @a[distance=0..24] ~ ~ ~ 2 0
execute as @e[scores={aj.spin.frame=41}] run execute at @s run playsound minecraft:entity.breeze.idle_air hostile @a[distance=0..24] ~ ~ ~ 2 0
execute as @e[scores={aj.spin.frame=51}] run execute at @s run playsound minecraft:entity.breeze.idle_air hostile @a[distance=0..24] ~ ~ ~ 2 0
execute as @e[scores={aj.spin.frame=61}] run execute at @s run playsound minecraft:entity.breeze.idle_air hostile @a[distance=0..24] ~ ~ ~ 2 0
execute as @e[scores={aj.spin.frame=71}] run execute at @s run playsound minecraft:entity.breeze.idle_air hostile @a[distance=0..24] ~ ~ ~ 2 0
execute as @e[scores={aj.spin.frame=21..75}] run execute at @s run function descent_minibosses:stargazer/spin_damage
execute as @e[scores={aj.teleport.frame=84}] run execute at @s run function descent_minibosses:stargazer/teleport/start
execute as @e[scores={aj.teleport.frame=61}] run execute at @s run playsound angelic_descent:teleport hostile @a[distance=0..24] ~ ~1 ~ 1.2 0.8
execute as @e[tag=aj.stargazer.root] run execute at @s run rotate @s facing entity @p
#execute as @e[tag=aj.stargazer.root] run execute at @s run execute unless score @s aj.slash.frame matches 1.. unless score @s aj.stab.frame matches 1.. unless score @s aj.spin.frame matches 1.. unless score @s aj.teleport.frame matches 1.. unless entity @p[distance=..1.47] run tp @s ^ ^ ^0.28
execute as @e[tag=aj.stargazer.root] run execute at @s run execute unless score @s aj.teleport.frame matches 1.. unless entity @p[distance=..1.47] run tp @s ^ ^ ^0.138
execute as @e[tag=aj.stargazer.root] run execute at @s run rotate @s ~ 0
scoreboard players add @e[tag=aj.stargazer.root] descent_stargazer_attack_timer 1

execute as @e[scores={descent_stargazer_attack_timer=1}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=30}] run execute at @s run function aj:stargazer/animations/slash/play
execute as @e[scores={descent_stargazer_attack_timer=106}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=121}] run execute at @s run function aj:stargazer/animations/slash/play
execute as @e[scores={descent_stargazer_attack_timer=196}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=210}] run execute at @s run function aj:stargazer/animations/stab/play
execute as @e[scores={descent_stargazer_attack_timer=303}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=318}] run execute at @s run function aj:stargazer/animations/slash/play
execute as @e[scores={descent_stargazer_attack_timer=394}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=410}] run execute at @s run function aj:stargazer/animations/spin/play
execute as @e[scores={descent_stargazer_attack_timer=550}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=565}] run execute at @s run function aj:stargazer/animations/teleport/play
execute as @e[scores={descent_stargazer_attack_timer=716}] run execute at @s run function aj:stargazer/animations/slash/play
execute as @e[scores={descent_stargazer_attack_timer=792}] run execute at @s run function aj:stargazer/animations/stab/play
execute as @e[scores={descent_stargazer_attack_timer=885}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=900}] run execute at @s run function aj:stargazer/animations/slash/play
execute as @e[scores={descent_stargazer_attack_timer=976}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=1000}] run execute at @s run function aj:stargazer/animations/teleport/play
execute as @e[scores={descent_stargazer_attack_timer=1150}] run execute at @s run function aj:stargazer/animations/spin/play
execute as @e[scores={descent_stargazer_attack_timer=1290}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=1305}] run execute at @s run function aj:stargazer/animations/slash/play
execute as @e[scores={descent_stargazer_attack_timer=1381}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=1396}] run execute at @s run function aj:stargazer/animations/stab/play
execute as @e[scores={descent_stargazer_attack_timer=1489}] run execute at @s run function aj:stargazer/animations/spin/play
execute as @e[scores={descent_stargazer_attack_timer=1629}] run execute at @s run function aj:stargazer/animations/idle/play
execute as @e[scores={descent_stargazer_attack_timer=1645}] run execute at @s run function aj:stargazer/animations/teleport/play
execute as @e[scores={descent_stargazer_attack_timer=1796..}] run scoreboard players set @s descent_stargazer_attack_timer 0
execute as @e[tag=descent_stargazer_marker] run execute at @s run tp @s @n[tag=aj.stargazer.root]
execute as @e[tag=aj.stargazer.root] run execute at @s unless entity @n[tag=descent_stargazer_marker,distance=..3] run loot spawn ~ ~ ~ loot descent_items:mobs/stargazer
execute as @e[tag=aj.stargazer.root] run execute at @s unless entity @n[tag=descent_stargazer_marker,distance=..3] run scoreboard players set @e[distance=..32,tag=aj.astronomer.root] descent_astronomer_dialog_timer -50
execute as @e[tag=aj.stargazer.root] run execute at @s unless entity @n[tag=descent_stargazer_marker,distance=..3] run function aj:stargazer/remove/this
execute as @e[tag=aj.stargazer.root] run execute at @s as @e[type=#minecraft:impact_projectiles,distance=0..2.3] run function descent_minibosses:stargazer/atomise
execute as @e[tag=aj.stargazer.root] run execute at @s as @e[tag=descent_bloom_projectile,distance=0..4.3] run function descent_minibosses:stargazer/atomise

scoreboard players add @e[tag=descent_stargazer_rift] descent_stargazer_rift_timer 1
execute as @e[scores={descent_stargazer_rift_timer=30}] run execute at @s run function descent_minibosses:stargazer/summon
execute as @e[scores={descent_stargazer_rift_timer=46}] run execute at @s as @n[tag=aj.alien_rift.root] run function aj:alien_rift/remove/this
execute as @e[scores={descent_stargazer_rift_timer=47}] run kill @s

scoreboard players add @e[tag=!ritual,type=item,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"interstellar_communicator"}}}}] descent_interstellar_communicator_timer 1
execute as @e[scores={descent_interstellar_communicator_timer=60..},type=item,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"interstellar_communicator"}}}}] run execute at @s run function descent_minibosses:stargazer/rift_summon

#astronomer
execute as @e[tag=descent_astronomer_marker] run execute at @s run rotate @s ~2 ~
execute as @e[tag=descent_astronomer_marker] run execute at @s unless score @n[tag=aj.astronomer.root] descent_astronomer_stagger_timer matches 1.. run tp @n[tag=aj.astronomer.root] ^ ^2 ^4
execute as @e[tag=descent_astronomer_entity] run execute at @s run tp @s @n[tag=aj.astronomer.root]
execute as @e[tag=aj.astronomer.root] run execute at @s run rotate @s facing entity @n[tag=descent_astronomer_marker]
execute as @e[tag=descent_astronomer_marker] run execute at @s at @n[tag=aj.astronomer.root] at @p[nbt=!{Dimension:"angelic_descent:the_void"}] rotated as @s run tp ~ ~ ~
execute as @e[tag=descent_astronomer_constellation_star_1] run execute at @s run rotate @s facing entity @n[tag=descent_astronomer_constellation_star_2]
execute as @e[tag=descent_astronomer_constellation_star_2] run execute at @s run rotate @s facing entity @n[tag=descent_astronomer_constellation_star_3]
execute as @e[tag=descent_astronomer_constellation_star_3] run execute at @s run rotate @s facing entity @n[tag=descent_astronomer_constellation_star_4]
execute as @e[tag=descent_astronomer_constellation_star_4] run execute at @s run rotate @s facing entity @n[tag=descent_astronomer_constellation_star_5]
execute as @e[tag=descent_astronomer_star,tag=!descent_astronomer_constellation_star_5] run execute at @s run function descent_minibosses:astronomer/constellation/start
scoreboard players remove @e[scores={descent_constellation_timer=1..}] descent_constellation_timer 1
execute as @e[tag=descent_constellation_2_active] run function descent_minibosses:astronomer/constellation/constellation_2
execute as @e[tag=descent_constellation_1_active] run function descent_minibosses:astronomer/constellation/constellation_1
execute as @e[tag=descent_constellation_3_active] run function descent_minibosses:astronomer/constellation/constellation_3
scoreboard players remove @e[scores={descent_astronomer_slash_timer=0..}] descent_astronomer_slash_timer 1
execute as @e[scores={descent_astronomer_slash_timer=0}] run execute at @s as @n[tag=aj.astronomer_slash.root] run function aj:astronomer_slash/remove/this
execute as @e[scores={descent_astronomer_slash_timer=0}] run execute at @s run particle dust_color_transition{from_color:[0.310,1.000,0.608],to_color:[0.361,1.000,0.788],scale:3.2} ^ ^1 ^1.5 0.3 0.3 0.3 0 15 normal
execute as @e[scores={descent_astronomer_slash_timer=0}] run execute at @s run particle dust_color_transition{from_color:[0.310,1.000,0.608],to_color:[0.361,1.000,0.788],scale:3.2} ^1 ^1 ^0.5 0.3 0.3 0.3 0 15 normal
execute as @e[scores={descent_astronomer_slash_timer=0}] run execute at @s run particle dust_color_transition{from_color:[0.310,1.000,0.608],to_color:[0.361,1.000,0.788],scale:3.2} ^-1 ^1 ^0.5 0.3 0.3 0.3 0 15 normal
execute at @e[tag=descent_astronomer_spear_holder] run particle minecraft:end_rod
execute as @e[tag=aj.astronomer_spear.root] run execute at @s if block ~ ~-1 ~ #minecraft:air if entity @p[distance=..2.3] run function descent_minibosses:astronomer/spear_explode
scoreboard players add @e[tag=aj.astronomer_spear.root] descent_astronomer_spear_timer 1
execute as @e[scores={descent_astronomer_spear_timer=200..}] run execute at @s run function descent_minibosses:astronomer/spear_explode
execute as @e[scores={aj.astronomer.astronomer_slash.frame=16}] run execute at @s run function descent_minibosses:astronomer/teleport/start
execute as @e[scores={aj.astronomer.astronomer_laser.frame=15..37}] run execute at @s run function descent_minibosses:astronomer/laser/start
execute as @e[scores={aj.astronomer.astronomer_spear.frame=12}] run execute at @s run function descent_minibosses:astronomer/spear_shoot
execute as @e[scores={descent_astronomer_spear_timer=170}] run execute at @s run playsound angelic_descent:subspace_beep hostile @a ~ ~ ~ 2 1.06

scoreboard players remove @e[scores={descent_astronomer_stagger_timer=1..}] descent_astronomer_stagger_timer 1

execute as @e[tag=aj.astronomer.root] run execute at @s unless entity @n[tag=descent_astronomer_entity,distance=0..1] run function descent_minibosses:astronomer/remove
execute as @e[tag=aj.astronomer.root] run execute unless score @s descent_astronomer_stagger_timer matches 1.. run scoreboard players add @s descent_astronomer_attack_timer 1
execute as @e[tag=aj.astronomer.root] run execute if score @s descent_astronomer_attack_timer matches 80.. run function descent_minibosses:astronomer/random_constellation

scoreboard players add @e[tag=!ritual,type=item,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"starlight_sigil"}}}}] descent_starlight_sigil_timer 1
execute as @e[scores={descent_starlight_sigil_timer=60..},type=item,nbt={Item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_data":{descent:"starlight_sigil"}}}}] run execute at @s run function descent_minibosses:astronomer/rift_summon

scoreboard players add @e[tag=descent_astronomer_rift] descent_astronomer_rift_timer 1
execute as @e[scores={descent_astronomer_rift_timer=30}] run execute at @s run function descent_minibosses:astronomer/summon
execute as @e[scores={descent_astronomer_rift_timer=46}] run execute at @s as @n[tag=aj.alien_rift.root] run function aj:alien_rift/remove/this
execute as @e[scores={descent_astronomer_rift_timer=47}] run kill @s


scoreboard players add @e[tag=aj.astronomer_slash.root] descent_astronomer_slash_remove_timer 1
execute as @e[scores={descent_astronomer_slash_remove_timer=200..}] run function aj:astronomer_slash/remove/this


#astronomer and stargazer dialog
execute as @e[tag=aj.astronomer.root] run execute at @s if entity @n[tag=aj.stargazer.root,distance=..32] run scoreboard players add @s descent_astronomer_dialog_timer 1
execute as @e[tag=aj.stargazer.root] run execute at @s if entity @n[tag=aj.astronomer.root,distance=..32] run scoreboard players add @s descent_stargazer_dialog_timer 1

execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 1 run title @a[distance=..64] actionbar "G"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 2 run title @a[distance=..64] actionbar "Gr"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 3 run title @a[distance=..64] actionbar "Gre"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 4 run title @a[distance=..64] actionbar "Gree"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 5 run title @a[distance=..64] actionbar "Greet"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 6 run title @a[distance=..64] actionbar "Greeti"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 7 run title @a[distance=..64] actionbar "Greetin"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 8 run title @a[distance=..64] actionbar "Greeting"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 9 run title @a[distance=..64] actionbar "Greetings"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 10 run title @a[distance=..64] actionbar "Greetings."
execute as @e[scores={descent_astronomer_dialog_timer=1..10}] run execute at @s run playsound angelic_descent:line_draw hostile @a ~ ~ ~ 2 1.5


execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 26 run title @a[distance=..64] actionbar "B"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 27 run title @a[distance=..64] actionbar "Be"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 28 run title @a[distance=..64] actionbar "Bee"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 29 run title @a[distance=..64] actionbar "Been"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 30 run title @a[distance=..64] actionbar "Been "
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 31 run title @a[distance=..64] actionbar "Been a"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 32 run title @a[distance=..64] actionbar "Been a "
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 33 run title @a[distance=..64] actionbar "Been a w"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 34 run title @a[distance=..64] actionbar "Been a wh"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 35 run title @a[distance=..64] actionbar "Been a whi"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 36 run title @a[distance=..64] actionbar "Been a whil"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 37 run title @a[distance=..64] actionbar "Been a while"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 38 run title @a[distance=..64] actionbar "Been a while,"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 39 run title @a[distance=..64] actionbar "Been a while, "
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 40 run title @a[distance=..64] actionbar "Been a while, h"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 41 run title @a[distance=..64] actionbar "Been a while, ha"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 42 run title @a[distance=..64] actionbar "Been a while, has"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 43 run title @a[distance=..64] actionbar "Been a while, hasn"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 44 run title @a[distance=..64] actionbar "Been a while, hasn’"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 45 run title @a[distance=..64] actionbar "Been a while, hasn’t"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 46 run title @a[distance=..64] actionbar "Been a while, hasn’t "
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 47 run title @a[distance=..64] actionbar "Been a while, hasn’t i"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 48 run title @a[distance=..64] actionbar "Been a while, hasn’t it"
execute as @e[tag=aj.stargazer.root] at @s if score @s descent_stargazer_dialog_timer matches 49 run title @a[distance=..64] actionbar "Been a while, hasn’t it?"
execute as @e[scores={descent_stargazer_dialog_timer=26..49}] run execute at @s run playsound minecraft:block.netherite_block.step hostile @a ~ ~ ~ 2 1.5

execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 64 run title @a[distance=..64] actionbar "Y"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 65 run title @a[distance=..64] actionbar "Ye"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 66 run title @a[distance=..64] actionbar "Yes"
execute as @e[tag=aj.astronomer.root] at @s if score @s descent_astronomer_dialog_timer matches 67 run title @a[distance=..64] actionbar "Yes."
execute as @e[scores={descent_astronomer_dialog_timer=64..67}] run execute at @s run playsound angelic_descent:line_draw hostile @a ~ ~ ~ 2 1.5

execute as @e[scores={descent_astronomer_dialog_timer=..-1}] run scoreboard players add @s descent_astronomer_dialog_timer 1
execute as @e[scores={descent_stargazer_dialog_timer=..-1}] run scoreboard players add @s descent_stargazer_dialog_timer 1

execute as @e[scores={descent_astronomer_dialog_timer=-49}] run execute at @s run title @a[distance=..64] actionbar "Y"
execute as @e[scores={descent_astronomer_dialog_timer=-48}] run execute at @s run title @a[distance=..64] actionbar "Yo"
execute as @e[scores={descent_astronomer_dialog_timer=-47}] run execute at @s run title @a[distance=..64] actionbar "You"
execute as @e[scores={descent_astronomer_dialog_timer=-46}] run execute at @s run title @a[distance=..64] actionbar "Your"
execute as @e[scores={descent_astronomer_dialog_timer=-45}] run execute at @s run title @a[distance=..64] actionbar "Your "
execute as @e[scores={descent_astronomer_dialog_timer=-44}] run execute at @s run title @a[distance=..64] actionbar "Your h"
execute as @e[scores={descent_astronomer_dialog_timer=-43}] run execute at @s run title @a[distance=..64] actionbar "Your hu"
execute as @e[scores={descent_astronomer_dialog_timer=-42}] run execute at @s run title @a[distance=..64] actionbar "Your hub"
execute as @e[scores={descent_astronomer_dialog_timer=-41}] run execute at @s run title @a[distance=..64] actionbar "Your hubr"
execute as @e[scores={descent_astronomer_dialog_timer=-40}] run execute at @s run title @a[distance=..64] actionbar "Your hubri"
execute as @e[scores={descent_astronomer_dialog_timer=-39}] run execute at @s run title @a[distance=..64] actionbar "Your hubris"
execute as @e[scores={descent_astronomer_dialog_timer=-38}] run execute at @s run title @a[distance=..64] actionbar "Your hubris "
execute as @e[scores={descent_astronomer_dialog_timer=-37}] run execute at @s run title @a[distance=..64] actionbar "Your hubris w"
execute as @e[scores={descent_astronomer_dialog_timer=-36}] run execute at @s run title @a[distance=..64] actionbar "Your hubris wa"
execute as @e[scores={descent_astronomer_dialog_timer=-35}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was"
execute as @e[scores={descent_astronomer_dialog_timer=-34}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was "
execute as @e[scores={descent_astronomer_dialog_timer=-33}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was a"
execute as @e[scores={descent_astronomer_dialog_timer=-32}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was al"
execute as @e[scores={descent_astronomer_dialog_timer=-31}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was alw"
execute as @e[scores={descent_astronomer_dialog_timer=-30}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was alwa"
execute as @e[scores={descent_astronomer_dialog_timer=-29}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was alway"
execute as @e[scores={descent_astronomer_dialog_timer=-28}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always"
execute as @e[scores={descent_astronomer_dialog_timer=-27}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always "
execute as @e[scores={descent_astronomer_dialog_timer=-26}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always g"
execute as @e[scores={descent_astronomer_dialog_timer=-25}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always go"
execute as @e[scores={descent_astronomer_dialog_timer=-24}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always goi"
execute as @e[scores={descent_astronomer_dialog_timer=-23}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always goin"
execute as @e[scores={descent_astronomer_dialog_timer=-22}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going"
execute as @e[scores={descent_astronomer_dialog_timer=-21}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going "
execute as @e[scores={descent_astronomer_dialog_timer=-20}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going t"
execute as @e[scores={descent_astronomer_dialog_timer=-19}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to"
execute as @e[scores={descent_astronomer_dialog_timer=-18}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to "
execute as @e[scores={descent_astronomer_dialog_timer=-17}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to b"
execute as @e[scores={descent_astronomer_dialog_timer=-16}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be"
execute as @e[scores={descent_astronomer_dialog_timer=-15}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be "
execute as @e[scores={descent_astronomer_dialog_timer=-14}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be y"
execute as @e[scores={descent_astronomer_dialog_timer=-13}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be yo"
execute as @e[scores={descent_astronomer_dialog_timer=-12}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be you"
execute as @e[scores={descent_astronomer_dialog_timer=-11}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your"
execute as @e[scores={descent_astronomer_dialog_timer=-10}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your "
execute as @e[scores={descent_astronomer_dialog_timer=-9}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your d"
execute as @e[scores={descent_astronomer_dialog_timer=-8}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your do"
execute as @e[scores={descent_astronomer_dialog_timer=-7}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your dow"
execute as @e[scores={descent_astronomer_dialog_timer=-6}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your down"
execute as @e[scores={descent_astronomer_dialog_timer=-5}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your downf"
execute as @e[scores={descent_astronomer_dialog_timer=-4}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your downfa"
execute as @e[scores={descent_astronomer_dialog_timer=-3}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your downfal"
execute as @e[scores={descent_astronomer_dialog_timer=-2}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your downfall"
execute as @e[scores={descent_astronomer_dialog_timer=-1}] run execute at @s run title @a[distance=..64] actionbar "Your hubris was always going to be your downfall."

execute as @e[scores={descent_astronomer_dialog_timer=-49..-1}] run execute at @s run playsound angelic_descent:line_draw hostile @a ~ ~ ~ 2 1.5

execute as @e[scores={descent_stargazer_dialog_timer=-39}] run execute at @s run title @a[distance=..64] actionbar "Y"
execute as @e[scores={descent_stargazer_dialog_timer=-38}] run execute at @s run title @a[distance=..64] actionbar "Yo"
execute as @e[scores={descent_stargazer_dialog_timer=-37}] run execute at @s run title @a[distance=..64] actionbar "You"
execute as @e[scores={descent_stargazer_dialog_timer=-36}] run execute at @s run title @a[distance=..64] actionbar "You "
execute as @e[scores={descent_stargazer_dialog_timer=-35}] run execute at @s run title @a[distance=..64] actionbar "You a"
execute as @e[scores={descent_stargazer_dialog_timer=-34}] run execute at @s run title @a[distance=..64] actionbar "You al"
execute as @e[scores={descent_stargazer_dialog_timer=-33}] run execute at @s run title @a[distance=..64] actionbar "You alw"
execute as @e[scores={descent_stargazer_dialog_timer=-32}] run execute at @s run title @a[distance=..64] actionbar "You alwa"
execute as @e[scores={descent_stargazer_dialog_timer=-31}] run execute at @s run title @a[distance=..64] actionbar "You alway"
execute as @e[scores={descent_stargazer_dialog_timer=-30}] run execute at @s run title @a[distance=..64] actionbar "You always"
execute as @e[scores={descent_stargazer_dialog_timer=-29}] run execute at @s run title @a[distance=..64] actionbar "You always "
execute as @e[scores={descent_stargazer_dialog_timer=-28}] run execute at @s run title @a[distance=..64] actionbar "You always w"
execute as @e[scores={descent_stargazer_dialog_timer=-27}] run execute at @s run title @a[distance=..64] actionbar "You always we"
execute as @e[scores={descent_stargazer_dialog_timer=-26}] run execute at @s run title @a[distance=..64] actionbar "You always wer"
execute as @e[scores={descent_stargazer_dialog_timer=-25}] run execute at @s run title @a[distance=..64] actionbar "You always were"
execute as @e[scores={descent_stargazer_dialog_timer=-24}] run execute at @s run title @a[distance=..64] actionbar "You always were "
execute as @e[scores={descent_stargazer_dialog_timer=-23}] run execute at @s run title @a[distance=..64] actionbar "You always were o"
execute as @e[scores={descent_stargazer_dialog_timer=-22}] run execute at @s run title @a[distance=..64] actionbar "You always were on"
execute as @e[scores={descent_stargazer_dialog_timer=-21}] run execute at @s run title @a[distance=..64] actionbar "You always were one"
execute as @e[scores={descent_stargazer_dialog_timer=-20}] run execute at @s run title @a[distance=..64] actionbar "You always were one "
execute as @e[scores={descent_stargazer_dialog_timer=-19}] run execute at @s run title @a[distance=..64] actionbar "You always were one o"
execute as @e[scores={descent_stargazer_dialog_timer=-18}] run execute at @s run title @a[distance=..64] actionbar "You always were one of"
execute as @e[scores={descent_stargazer_dialog_timer=-17}] run execute at @s run title @a[distance=..64] actionbar "You always were one of "
execute as @e[scores={descent_stargazer_dialog_timer=-16}] run execute at @s run title @a[distance=..64] actionbar "You always were one of t"
execute as @e[scores={descent_stargazer_dialog_timer=-15}] run execute at @s run title @a[distance=..64] actionbar "You always were one of th"
execute as @e[scores={descent_stargazer_dialog_timer=-14}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the"
execute as @e[scores={descent_stargazer_dialog_timer=-13}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the "
execute as @e[scores={descent_stargazer_dialog_timer=-12}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the w"
execute as @e[scores={descent_stargazer_dialog_timer=-11}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the we"
execute as @e[scores={descent_stargazer_dialog_timer=-10}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the wea"
execute as @e[scores={descent_stargazer_dialog_timer=-9}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weak"
execute as @e[scores={descent_stargazer_dialog_timer=-8}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weake"
execute as @e[scores={descent_stargazer_dialog_timer=-7}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker"
execute as @e[scores={descent_stargazer_dialog_timer=-6}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker "
execute as @e[scores={descent_stargazer_dialog_timer=-5}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker o"
execute as @e[scores={descent_stargazer_dialog_timer=-4}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker on"
execute as @e[scores={descent_stargazer_dialog_timer=-3}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker one"
execute as @e[scores={descent_stargazer_dialog_timer=-2}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker ones"
execute as @e[scores={descent_stargazer_dialog_timer=-1}] run execute at @s run title @a[distance=..64] actionbar "You always were one of the weaker ones."

execute as @e[scores={descent_stargazer_dialog_timer=-39..-1}] run execute at @s run playsound minecraft:block.netherite_block.step hostile @a ~ ~ ~ 2 1.5