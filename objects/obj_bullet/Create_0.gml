//basic
intent = "fly";

life = 600;
timer = life;

//fly mode
	t = 0;
	increment = 12;
	amplitude = 5;

	xx = x;
	yy = y;

	forward_speed = 1;
	direction = image_angle; 

	//track mode
	x_targ = obj_player.x;
	y_targ = obj_player.y;
	y_target = y - 10;
	
has_run = false;

move_direction = point_direction(x,y,x_targ,y_targ);
