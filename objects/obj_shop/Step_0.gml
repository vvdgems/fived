// Bring the menu back once the conversation is over. The 2-frame delay stops
// the key press that closed the textbox from also hitting the menu.
if (talking && !instance_exists(obj_textbox))
{
	talkDelay++;
	if (talkDelay >= 2)
	{
		instance_activate_object(obj_menu);
		talking   = false;
		talkDelay = 0;
	}
}
