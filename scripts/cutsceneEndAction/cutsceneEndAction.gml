function cutEndAction(){
	scene++;
	
	if (scene > array_length(scene_info)-1)
	{
		instance_destroy();	
		exit;
	}
	
	event_perform(ev_other, ev_user0);
}