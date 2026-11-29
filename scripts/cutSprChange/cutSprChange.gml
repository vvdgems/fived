function cutSprChange(obj, newSpr, spd = 1){
	obj.sprite_index = newSpr;
	obj.image_speed = spd;
	cutEndAction();
}