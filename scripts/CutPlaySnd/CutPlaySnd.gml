function cutPlaySnd(sndID, priority, loops,vol,pitch){
	audio_play_sound(sndID,priority,loops,vol,0,pitch);
	cutEndAction()
}