execute unless score @s icew.phase matches 3 rotated 0 90 positioned ~ ~-1.75 ~ run function icewarrior:boss/effects/snowflake_particles
data modify entity @n[type=item_display,tag=aj.ice_warrior.bone.trident,distance=..4] view_range set value 1b
data modify entity @n[type=item_display,tag=aj.ice_warrior.bone.left_claw,distance=..4] view_range set value 0b
data modify entity @n[type=item_display,tag=aj.ice_warrior.bone.right_claw,distance=..4] view_range set value 0b