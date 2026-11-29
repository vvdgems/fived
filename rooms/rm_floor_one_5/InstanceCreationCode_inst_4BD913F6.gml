t_scene_info =
[
	[cutMoveObj, obj_player, 83, 90, false, 1],
	
	[cutChangeVar, obj_player, "facing", "hold_on"],
	[cutChangeVar, obj_player, "image_speed", 0],
	[cutChangeVar, obj_player, "image_index", 0],
	
	[cutDialogue, ["It appears we have reached the same timeline."]],
	[cutDialogue, ["I have been observing you, human."]],
	[cutChangeVar, obj_bacman, "sprite_index", spr_bacl],
	[cutMoveObj, obj_bacman, -10, 0, true, 1],
	[cutDialogue, ["You have seen the way everywhere looks."]],
	[cutChangeVar, obj_bacman, "sprite_index", spr_bacu],
	[cutMoveObj, obj_bacman, 0, -10, true, 1],
	[cutDialogue, ["I can see timelines to jump into everywhere, \nand you see what looks to be noise."]],
	[cutDialogue, ["My lab is open to you. There exists timelines where \nyou visit, and where you dont. "]],
	
	[cutChangeVar, obj_bacman, "sprite_index", spr_bacd],
	[cutWait, 0.2],
	[cutChangeVar, obj_bacman, "sprite_index", spr_bacr],
	[cutWait, 0.5],
	
	[cutMoveObj, obj_bacman, 248, 90, false, 1],
	[cutWait, 2],
	
	[cutChangeVar, obj_player, "facing", "right"],
]