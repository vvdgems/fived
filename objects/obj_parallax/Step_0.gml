var _cx = camera_get_view_x(view_camera[0]);
var _cy = camera_get_view_y(view_camera[0]);
var _xspd = 0;
_cx += _xspd;
var _yspd = 0;
_cy += _yspd;
camera_set_view_pos(view_camera[0], _cx, _cy);

var _b = ds_map_find_first(background_map);
repeat(ds_map_size(background_map))
    {
    layer_x(_b, background_map[? _b] * _cx);
	layer_y(_b, background_map[? _b] * _cy);
    _b = ds_map_find_next(background_map, _b);
    }