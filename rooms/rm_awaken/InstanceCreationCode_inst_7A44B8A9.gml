t_scene_info =
[
	[cutChangeVar, obj_player, "facing", "hold_on"],
	[cutChangeVar, obj_player, "sprite_index", spr_player_awaken],
	[cutChangeVar, obj_player, "image_speed", 1],
	[cutWait, 3.95],
	[cutMoveObj, obj_player, 104, 81, false, 1],
	
	[cutChangeVar, obj_player, "facing", "down"]
]