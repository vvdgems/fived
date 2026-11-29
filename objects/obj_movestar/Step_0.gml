if enabled = true && place_meeting(x,y,obj_player)
{
	var _inst = instance_create_depth(0, 0, 0, obj_transition);
	_inst.col = col;
	_inst.target_room = target_room; 
	_inst.target_x = target_x;
	_inst.target_y = target_y;
}