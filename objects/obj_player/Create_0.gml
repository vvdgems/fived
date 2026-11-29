hsp = 0;
vsp = 0;

//hi
walk_multiplier = 0.3; // ooh look at me and my fancy "walk multiplier" instead of "walk speed" aren't i just soooo PROFESSIONAL?!??!

canmove = true;

is_invincible = false;
invincibility_duration = 60; // 1 second at 60 FPS

// Start in WASD mode (true = WASD layout, false = Arrow layout)
is_wasd_mode = false;

// Initialize Facing Direction & States
facing = "down"; 

enum PLAYERSTATE {
    FREE,
	WEAPON
}

state = PLAYERSTATE.FREE;
attack_timer = 0;
equipped_sword_id = "null";

sword = 0;
armor = 0;

combo_count = 0;
combo_timer = 0;

text_s = false;
text_t_s = "not enough magic points!!!";
text_time = 20;

hp = 100;
maxhp = 100;

base_atk = 1;
atk = 0;
base_def = 2;
def = 0;
base_spd = 1;
spd = base_spd;

bux = 0;

lvl = 1;
xp = 0;

timer = 0;

z = 0;
z_speed = 0;
gravity_val = 0.15;
infinite_fall_enabled = true;

battleON = false;

sanity = 100;
maxSanity = 100;

cooldown = 0;
spr_alpha = 1.0;
dim = false;

enemy = 0;
jump_dx = 0;
jump_dy = 0;
jump_step = 0;   // pixels per frame while airborne
safety_loop = 0; // if you don't already init this

returning = false;
return_x = x;
return_y = y;
start_x = x;
start_y = y;
return_speed = 0.15;

// ##########################################################################
// CREATE EVENT ADDITIONS  (add these to obj_player's Create event)
// ##########################################################################

// Collision helpers (defined once instead of repeating long place_meeting chains)
solid_at = function(_x, _y) {
    return place_meeting(_x, _y, obj_wall) || place_meeting(_x, _y, obj_hurdle);
};
wall_at = function(_x, _y) {
    return place_meeting(_x, _y, obj_wall);   // hurdles are passable while airborne
};

// Sprite lookup tables (replaces the long if/else chains)
walk_sprites = {
    right : spr_player_right,
    left  : spr_player_left,
    up    : spr_player_up,
    down  : spr_player_down
};
jump_sprites = {
    right : spr_player_jump_right,
    left  : spr_player_jump_left,
    up    : spr_player_jump_up,
    down  : spr_player_jump_down
};


inv_open    = false;   // set this to true from your inventory code (was a dead local var before)
trail_timer = 0;
battleON    = false;
if (z_speed == undefined) z_speed = 0;

sitting = false;

if (!variable_global_exists("gold"))      global.gold = 10777770;
if (!variable_global_exists("inventory")) global.inventory = [];

skills = []