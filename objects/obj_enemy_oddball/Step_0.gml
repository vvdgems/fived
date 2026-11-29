var final_hsp = 0;
var final_vsp = 0;

// --- STATE CHECK & MOVEMENT CALCULATION ---
if (instance_exists(obj_player) && point_distance(x, y, obj_player.x, obj_player.y) <= detect_radius) 
{
    // === CHASE PLAYER ===
    var dir = point_direction(x, y, obj_player.x, obj_player.y);
    final_hsp = lengthdir_x(chase_spd, dir);
    final_vsp = lengthdir_y(chase_spd, dir);
} 
else 
{
    // === WANDER AROUND ===
    wander_timer--;
    
    // Change wandering direction periodically
    if (wander_timer <= 0) {
        wander_timer = irandom_range(60, 150); // Change direction every 1-2.5 seconds
        wander_dir = choose(0, 45, 90, 135, 180, 225, 270, 315, random(360));
    }
    
    final_hsp = lengthdir_x(move_spd, wander_dir);
    final_vsp = lengthdir_y(move_spd, wander_dir);
}

// --- COLLISION SYSTEM (Walls, Hurdles, and Player) ---

// Horizontal Collision
var onepixel = sign(final_hsp);
if (place_meeting(x + final_hsp, y, obj_wall) || place_meeting(x + final_hsp, y, obj_hurdle) || place_meeting(x + final_hsp, y, obj_player)) {
    while (!place_meeting(x + onepixel, y, obj_wall) && !place_meeting(x + onepixel, y, obj_hurdle) && !place_meeting(x + onepixel, y, obj_player)) {
        x += onepixel;
    }
    final_hsp = 0;
    wander_dir = random(360); // Pick a new direction if bumped into a wall
}
x += final_hsp;

// Vertical Collision
var oneypixel = sign(final_vsp);
if (place_meeting(x, y + final_vsp, obj_wall) || place_meeting(x, y + final_vsp, obj_hurdle) || place_meeting(x, y + final_vsp, obj_player)) {
    while (!place_meeting(x, y + oneypixel, obj_wall) && !place_meeting(x, y + oneypixel, obj_hurdle) && !place_meeting(x, y + oneypixel, obj_player)) {
        y += oneypixel;
    }
    final_vsp = 0;
    wander_dir = random(360); // Pick a new direction if bumped into a wall
}
y += final_vsp;

// --- WHAT HAPPENS UPON COLLIDING WITH THE PLAYER ---
if (instance_exists(obj_player) && place_meeting(x, y, obj_player))
{
    // Put what you want to happen when it touches the player here!
    // For example:
    // obj_player.hp -= 1;
    // instance_destroy(); // if the enemy disappears on hit
}