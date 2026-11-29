hover = 0;
active = true;
subMenuLevel = 0;

menuOpen     = false;
menuProgress = 0;

// Where the menu is drawn when fully open (the destination)
menuEndX   = x + 125;
menuEndY   = y + 90;

// Where it starts when closed (the slide-in origin)
menuStartX = menuEndX;       // same X = pure vertical slide
menuStartY = menuEndY + 200; // 200px below the destination

menuSpeed  = 0.15;           // lower = slower/smoother