function cutMoveObj(obj,_x,_y,relative,spd){
	if x_dest == -1 
	{
		if !relative
		{	
			x_dest = _x;
			y_dest = _y;
		} else {
			x_dest = obj.x + _x;
			y_dest = obj.y + _y;
		}
	}
	
	var xx = x_dest;
	var yy = y_dest;
	
	with(obj)
	{
		
		if point_distance(x,y,xx,yy) >= spd {
			var dir = point_direction(x,y,xx,yy);
			var ldirx = lengthdir_x(spd,dir);
			var ldiry = lengthdir_y(spd,dir);
		
			x += ldirx;
			y += ldiry;
		} else {
			x = xx;
			y = yy;
			
			with (other) {
				x_dest = -1;
				y_dest = -1;
				cutEndAction();
			}
		}
	}
}