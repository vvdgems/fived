// Draw event on obj_shop
var _cx = 0, _cy = 0, _cw = room_width, _ch = room_height;

if (view_enabled && view_visible[0])
{
	var _cam = view_camera[0];
	_cx = camera_get_view_x(_cam);
	_cy = camera_get_view_y(_cam);
	_cw = camera_get_view_width(_cam);
	_ch = camera_get_view_height(_cam);
}

// Background covers the whole view
draw_sprite_stretched(bgSprite, 0, _cx, _cy, _cw, _ch);

bustTimer += 0.025;                         // speed: lower = slower breaths
var _breath = sin(bustTimer);

var _yscale = 1 + _breath * 0.025;          // chest rises and falls
var _xscale = 1 - _breath * 0.005;         // tiny opposite squeeze so it feels like volume

draw_sprite_ext(bustSprite, 0, bustX, bustY, _xscale, _yscale, 0, c_white, 1);