t_scene_info = 
[
	[cutChangeVar, obj_player, "facing", "hold_on"],
	[cutChangeVar, obj_player, "sprite_index", spr_player_down],
	[cutChangeVar, obj_player, "image_speed", 0],
	[cutChangeVar, obj_player, "image_index", 0],

	[cutWait, 2],
	[screen_shake, 0.5, 20], 
	[cutWait, 2],
	[screen_shake, 0.5, 20], 
	[cutWait, 2],
	[cutMoveObj, obj_player, 112, 703, false, 0.5],
	[cutWait, 2],
	
	[cutChangeVar, obj_dark, "startDark", true],
	[cutWait, 4],
	[cutInstanceCreate,x,y, "Instances", obj_hands],
	[cutWait, 5],
	[new_encounter, [global.enemies.boss], spr_cfhandz]	
]