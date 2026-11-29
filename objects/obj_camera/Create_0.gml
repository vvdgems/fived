camera_width = 213;
camera_height = 160;
follow = obj_player;
x_to = x;
y_to = y;

shake_length = 0;
shake_magnitude = 0;
shake_remain = 0;

hue_variable = 0;
is_that_a_gubby = 0.1;

randomise();
global.partSys = part_system_create();

part_system_depth(global.partSys, -100);

background_map = ds_map_create();

// layer name/ID -> parallax factor (0 = stays fixed to the room, 1 = moves with the camera)
background_map[? layer_get_id("Backgrounds_1")] = 0.75;
background_map[? layer_get_id("rgb")] = 0.25;
// add one line per parallax layer
