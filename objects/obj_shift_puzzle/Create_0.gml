sq_dr_x = 80;
sq_dr_y = 128;

lt_dr_x = 180;
lt_dr_y = 228;

grid_size = 8;
selected = 0;

shapes = [
    { 
        sprite: triangle, x: x, y: y, rot: 0, fade: 0, complete: false,
        target_x: 96, target_y: 144, target_rot: 0, spriteGoal: triangle_1
    },
    { 
        sprite: triangle, x: x + 32, y: y, rot: 0, fade: 0, complete: false,
        target_x: 96 + 32, target_y: 144, target_rot: 90, spriteGoal: triangle_1 
    }
];

amt = array_length(shapes);
puzzle_solved = false;

active = false;
anim_progress = 0;

function shape_try_complete(_shape, _pos_tol = 4, _rot_tol = 3) {
    if (_shape.complete) return false;

    if (shape_check_complete(_shape, _pos_tol, _rot_tol)) {
        _shape.complete = true;
        _shape.x = _shape.target_x;
        _shape.y = _shape.target_y;
        _shape.rot = _shape.target_rot;
        return true;
    }
    return false;
}

function shape_check_complete(_shape, _pos_tol = 4, _rot_tol = 3) {
    var pos_ok = point_distance(_shape.x, _shape.y,
                                _shape.target_x, _shape.target_y) < _pos_tol;
    var rot_ok = abs(angle_difference(_shape.rot, _shape.target_rot)) < _rot_tol;

    return pos_ok && rot_ok;
}