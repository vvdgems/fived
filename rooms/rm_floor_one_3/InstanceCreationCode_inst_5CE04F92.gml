
t_scene_info = 
[
	[cutChangeVar, obj_player, "facing", "hold_on"],
	[cutChangeVar, obj_player, "sprite_index", spr_player_left],
	[cutChangeVar, obj_player, "image_speed", 0],
	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.IDLE],

	[cutMoveObj, obj_shithead_cutscene, 0, 500, true, 4],
	[cutWait, 1.5],
	[cutPlaySnd, snd_shithead_intro, 1, false, 1, 1],

	[cutChangeVar, obj_player, "sprite_index", spr_player_left_STFU],
	[cutWait, 1.5],

	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.SPIN],
	[cutDialogue, ["HEY.. YOURE A... A HUMAN!"]],
	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.BOB],
	[cutDialogue, ["WELL I'LL BE DA(R)MNED IS IT RARE TO SEE ONE OF YOU 3RD DIMENSIONALS HERE!"]],
	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.IDLE],
	[cutDialogue, ["YOU SEEM LIKE A REAL GOOD PAL, I TELL YOU!"]],

	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.POWER],
	[cutDialogue, ["LISTEN KID, I'M A MAN OF [color:super_bean]P O W E R [/color]."]],
	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.BOB],
	[cutDialogue, ["I MEAN, WHO WOULD(NT) WANNA BE A MAN OF POWER, AMIRITE?"]],
	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.IDLE],
	[cutDialogue, ["ITS A BEAUT(Y)FUL THING, I TELL YA."]],

	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.NERV],
	[cutDialogue, ["WELL ANYWAYS, LISTEN. I WAS OFF TO GO DO SOME VERY IMPORTA('NT) BUSINESS. SO, ILL GET OUT OF YOUR HAIR."]],
	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.SPIN],
	[cutDialogue, ["SEE YOU AROUND, LITTLE SH(M)IT!"]],

	[cutChangeVar, obj_shithead_cutscene, "state", PAPER_STATE.IDLE],
	[cutMoveObj, obj_shithead_cutscene, 0, -500, true, 9],

	[cutWait, 1.5],
	[cutChangeVar, obj_player, "sprite_index", spr_player_left],
	[cutChangeVar, obj_player, "facing", "left"],
]
