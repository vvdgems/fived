if (closing > 0)
{
	closing--;
	if (closing == 0)
	{
		instance_activate_all();
		instance_destroy();
	}
	exit;
}

if (openGrace > 0)
{
	openGrace--;
	exit;
}

if (messageTimer > 0)
{
	messageTimer--;
	if (messageTimer == 0) message = "";
}

UpdateLayout();

if (InputClose())
{
	CloseMenu();
	exit;
}

switch (screen)
{
	case "main":   UpdateMain();   break;
	case "list":   UpdateList();   break;
	case "target": UpdateTarget(); break;
}
