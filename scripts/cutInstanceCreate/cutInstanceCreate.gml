function cutInstanceCreate(_x,_y,_layer,obj){
	var inst = instance_create_layer(_x,_y,_layer,obj);
	
	cutEndAction();
	
	return inst;
}