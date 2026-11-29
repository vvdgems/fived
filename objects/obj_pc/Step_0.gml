// Mouse wheel scrolling
if (mouse_wheel_up()) {
    scroll_y -= scroll_speed;
}

if (mouse_wheel_down()) {
    scroll_y += scroll_speed;
}

// Clamp scroll position
var max_scroll = max(0, text_height - view_height);
scroll_y = clamp(scroll_y, 0, max_scroll);