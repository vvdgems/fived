function mouseCutsceneCheck(){
	if mouse_check_button_pressed(mb_any)
	{
		instance_create_depth(mouse_x,mouse_y,-9,obj_boom)	;
		cutEndAction();
	}
}