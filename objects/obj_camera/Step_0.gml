// --- FOLLOW ---
if (instance_exists(follow))
{
    x_to = follow.x;
    y_to = follow.y;
}

x = lerp(x, x_to, follow_lerp);
y = lerp(y, y_to, follow_lerp);

// --- SHAKE (skipped entirely when idle) ---
var _shake_x = 0, _shake_y = 0;
if (shake_remain > 0)
{
    _shake_x = random_range(-shake_remain, shake_remain);
    _shake_y = random_range(-shake_remain, shake_remain);
    shake_remain = max(0, shake_remain - (shake_magnitude / shake_length));
}

// --- CLAMP TO ROOM + FINAL POSITION ---
var _cam_x = clamp(x, half_w, room_width  - half_w) - half_w + _shake_x;
var _cam_y = clamp(y, half_h, room_height - half_h) - half_h + _shake_y;
camera_set_view_pos(cam, _cam_x, _cam_y);

// --- PARALLAX (only when the camera actually moved) ---
if (_cam_x != cam_x_prev || _cam_y != cam_y_prev)
{
    cam_x_prev = _cam_x;
    cam_y_prev = _cam_y;

    for (var _i = 0; _i < parallax_count; _i++)
    {
        var _f = parallax_factors[_i];
        var _l = parallax_layers[_i];
        layer_x(_l, _f * _cam_x);
        layer_y(_l, _f * _cam_y);
    }
}

// --- RGB BACKGROUND SHIFT ---
hue_variable = (hue_variable + is_that_a_gubby) mod 256;
var _col = make_colour_hsv(hue_variable, hue_saturation, 255);

if (rgb_back != -1)   layer_background_blend(rgb_back, _col);
if (rgb_back_t != -1) layer_background_blend(rgb_back_t, _col);