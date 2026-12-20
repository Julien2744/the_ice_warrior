execute if score @s icew.iceRingDuration matches 1..50 run scoreboard players remove @s icew.iceRingDuration 1
execute if score @s icew.iceRingDuration matches 48 run return run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0.28401542f,0.0f,0.0f,0.9588198f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.75f,4.0f,0.75f],translation:[0.0f,0.0f,0.0f]}}

execute if score @s[tag=!icew.iceMasterSummon] icew.iceRingDuration matches 47 positioned ^0.6 ^ ^1.25 positioned ~ ~0.5 ~ run damage @n[type=!#icewarrior:non_living,tag=!icew.immune,distance=..0.5] 12 icewarrior:ice_spike_attack
execute if score @s[tag=icew.iceMasterSummon] icew.iceRingDuration matches 47 positioned ^0.6 ^ ^1.25 positioned ~ ~0.5 ~ run return run function icewarrior:ice_spike/master_calc_damage

execute if score @s icew.iceRingDuration matches 47 positioned ^0.6 ^ ^1.25 positioned ~ ~0.5 ~ run effect give @n[type=!#icewarrior:non_living,type=!player,tag=!icew.immune,distance=..0.5] minecraft:freezing 8 2 false
execute if score @s icew.iceRingDuration matches 47 positioned ^0.6 ^ ^1.25 positioned ~ ~0.5 ~ run return run effect give @p[gamemode=!creative,gamemode=!spectator,tag=!icew.immune,distance=..0.5] minecraft:freezing 8 2 false

execute if score @s icew.iceRingDuration matches 0 positioned ^0.6 ^ ^1.25 positioned ~ ~0.5 ~ run particle block{block_state:"minecraft:ice"} ~ ~0.25 ~ 0.25 0.5 0.25 0.25 10 normal
execute if score @s icew.iceRingDuration matches 0 on passengers run kill @s
execute if score @s icew.iceRingDuration matches 0 run kill @s