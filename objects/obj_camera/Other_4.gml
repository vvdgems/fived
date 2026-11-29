cam    = view_camera[0];
half_w = camera_width  * 0.5;
half_h = camera_height * 0.5;

follow_lerp  = 0.5;   // 0..1, higher = snappier
cam_x_prev   = undefined;
cam_y_prev   = undefined;

// Parallax: flatten the ds_map into arrays once
parallax_layers  = [];
parallax_factors = [];
var _key = ds_map_find_first(background_map);
while (!is_undefined(_key))
{
    array_push(parallax_layers,  _key);
    array_push(parallax_factors, background_map[? _key]);
    _key = ds_map_find_next(background_map, _key);
}
parallax_count = array_length(parallax_layers);

// RGB background: look up ids once
is_lab = (room == rm_floor_one_lab);
is_bliss = (room == rm_floor_one_pt_four);
rgb_back = -1;
rgb_back_t = -1;

if (layer_exists("rgb"))
{
    rgb_back = layer_background_get_id(layer_get_id("rgb"));
    if (is_lab) layer_background_alpha(rgb_back, 0.33);
}
if (!is_lab && layer_exists("Backgrounds_1"))
{
    rgb_back_t = layer_background_get_id(layer_get_id("Backgrounds_1"));
}
hue_saturation = 255;
if (is_lab) hue_saturation = 128;
if (is_bliss) hue_saturation = 0;