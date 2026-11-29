// 1. Find the distance to the target
var _dist = point_distance(x, y, target.x, target.y);

// 2. Check if we are close enough to reach it this frame
if (_dist <= 10) {
    x = target.x;
    y = target.y;
    instance_destroy();
} else {
    // 3. Find the angle from self to target and move towards it
    var _dir = point_direction(x, y, target.x, target.y);
    
    x += lengthdir_x(10, _dir);
    y += lengthdir_y(10, _dir);
}