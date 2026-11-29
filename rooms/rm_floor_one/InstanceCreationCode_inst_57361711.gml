if (variable_global_exists("beenHere"))
{
    enabled = true;
	col = c_black
	target_room = rm_floor_one_pt_one;
	target_x = 288;
	target_y = 88;
}
else
{
	instance_destroy();
}

visible = false;