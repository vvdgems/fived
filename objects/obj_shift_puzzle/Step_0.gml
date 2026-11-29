anim_progress = lerp(anim_progress, active ? 1 : 0, 0.15);

for (var i = 0; i < array_length(shapes); i++) {
    var s = shapes[i];
    s.fade = lerp(s.fade, s.complete ? 1 : 0, 0.025);
}

if (!active || puzzle_solved) exit;

obj_player.canmove = false;

var current_shape = shapes[selected];

if (keyboard_check_pressed(vk_left))  { current_shape.x -= grid_size; }
if (keyboard_check_pressed(vk_right)) { current_shape.x += grid_size; }
if (keyboard_check_pressed(vk_up))    { current_shape.y -= grid_size; }
if (keyboard_check_pressed(vk_down))  { current_shape.y += grid_size; }

current_shape.x = round(current_shape.x / grid_size) * grid_size;
current_shape.y = round(current_shape.y / grid_size) * grid_size;

if (keyboard_check_pressed(ord("Z"))) {
    current_shape.rot = (current_shape.rot - 90 + 360) % 360;
}
if (keyboard_check_pressed(ord("X"))) {
    current_shape.rot = (current_shape.rot + 90) % 360;
}

if (shape_try_complete(current_shape, 0.5, 0.5)) {
    var count = array_length(shapes);
    for (var n = 1; n <= count; n++) {
        var next = (selected + n) % count;
        if (!shapes[next].complete) {
            selected = next;
            break;
        }
    }
}

var all_correct = true;
for (var i = 0; i < array_length(shapes); i++) {
    if (!shapes[i].complete) {
        all_correct = false;
        break;
    }
}

if (all_correct) {
    puzzle_solved = true;
    active = false;
	
	var _wall = instance_nearest(obj_player.x,obj_player.y,obj_lock_wall)

    if (instance_exists(_wall)) {
		_wall.puzzle_solved = true;
    }
}

if (!active) {
    obj_player.canmove = true;
	obj_player.facing = "down";
}