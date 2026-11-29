function cutInstDes(_x,_y,obj){
	var inst = instance_nearest(_x,_y,obj);
	instance_destroy(inst);
	cutEndAction();
}