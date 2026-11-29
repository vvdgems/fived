// Inherit the parent event
event_inherited();

// Movement Speeds
move_spd = 0.75;         // Speed while wandering
chase_spd = 1.275;        // Speed while chasing player

// Detection Settings
detect_radius = 70;    // Distance (in pixels) to spot player

// Movement components
hsp = 0;
vsp = 0;

// Wandering state variables
wander_timer = 0;
wander_dir = random(360);