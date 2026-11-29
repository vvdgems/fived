if (variable_global_exists("beenHere"))
{
    enabled = true;
	target_room = rm_floor_one_7;
	target_x = 335;
	target_y = 368;
}
else
{
	instance_destroy();
}