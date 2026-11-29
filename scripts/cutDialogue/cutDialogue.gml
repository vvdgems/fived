function cutDialogue(_string){
	
	var inst = instance_create_layer(0,0,"Instances",obj_textbox);
	inst.dialogue = _string;
	cutEndAction()
}