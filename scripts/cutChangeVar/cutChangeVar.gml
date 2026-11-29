function cutChangeVar(obj, varname, value){
	with instance_nearest(obj_player.x,obj_player.y,obj) {variable_instance_set(id,varname,value);}
	cutEndAction()
}