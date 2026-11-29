// ==========================================
// 1. SETUP
// ==========================================
depth = -10;
hp = min(hp, maxhp);

input_steps();

mask_index = (z > 0) ? msk_norm : msk_jump;

var _can_act = canmove && !returning;

// ==========================================
// 2. RETURNING MECHANIC (FALLBACK / RESET)
// ==========================================
if (returning) {
    if ((trail_timer++ mod 2) == 0) {
        var _t = instance_create_depth(x, y, depth + 1, obj_trail);
        _t.sprite_index = sprite_index;
        _t.image_index  = image_index;
        _t.image_xscale = image_xscale;
        _t.image_yscale = image_yscale;
    }

    x = lerp(x, return_x, return_speed);
    y = lerp(y, return_y, return_speed);

    if (point_distance(x, y, return_x, return_y) < 1) {
        x = return_x;
        y = return_y;
        returning = false;
    }
}

// ==========================================
// 3. INPUT & SPEED
// ==========================================
var _in_x = 0, _in_y = 0;
var _final_hsp = 0, _final_vsp = 0;

if (_can_act) {
    _in_x = right - left;
    _in_y = down - up;

    var _speed = spd * (shift ? 1.3 : 1);
    if (_in_x != 0 && _in_y != 0) _speed *= 0.7071; // no faster diagonals

    _final_hsp = _in_x * _speed;
    _final_vsp = _in_y * _speed;
}

hsp = _final_hsp;
vsp = _final_vsp;

// ==========================================
// 4. MOVEMENT & COLLISION
// ==========================================
if (_can_act) {
    if (z == 0) {
        // --- GROUND: slopes + wall/hurdle collision, one axis at a time ---
        if (_final_hsp != 0) {
            var _dir_x = sign(_final_hsp);
            var _max_climb = ceil(abs(_final_hsp));

            if (solid_at(x + _final_hsp, y)) {
                var _climb = 0;
                while (_climb <= _max_climb && solid_at(x + _final_hsp, y - _climb)) _climb++;

                if (solid_at(x + _final_hsp, y - _climb)) {
                    // Blocked: slide up to the obstacle (bounded loop)
                    var _guard = _max_climb + 1;
                    while (_guard-- > 0 && !solid_at(x + _dir_x, y)) x += _dir_x;
                    _final_hsp = 0;
                } else {
                    y -= _climb;
                }
            }
            x += _final_hsp;
        }

        if (_final_vsp != 0) {
            if (solid_at(x, y + _final_vsp)) {
                var _dir_y = sign(_final_vsp);
                var _guard = ceil(abs(_final_vsp)) + 1;
                while (_guard-- > 0 && !solid_at(x, y + _dir_y)) y += _dir_y;
                _final_vsp = 0;
            }
            y += _final_vsp;
        }

        // Stick to downhill slopes (only check if actually moving horizontally)
        if (_final_hsp != 0 && _in_y >= 0 && !solid_at(x, y + 1) && solid_at(x, y + abs(_final_hsp) + 1)) {
            var _guard = ceil(abs(_final_hsp)) + 1;
            while (_guard-- > 0 && !solid_at(x, y + 1)) y++;
        }
    }
    else {
        // --- AIR: sub-pixel stepping; walls block, hurdles can be passed over ---
        var _rem = abs(_final_hsp), _sx = sign(_final_hsp);
        while (_rem > 0) {
            var _step = min(1, _rem) * _sx;
            if (wall_at(x + _step, y)) break;
            x += _step;
            _rem--;
        }

        _rem = abs(_final_vsp);
        var _sy = sign(_final_vsp);
        while (_rem > 0) {
            var _step = min(1, _rem) * _sy;
            if (wall_at(x, y + _step)) break;
            y += _step;
            _rem--;
        }
    }
}

// ==========================================
// 5. JUMPING & Z-AXIS PHYSICS
// ==========================================
if (instance_exists(obj_jump)) {
    // Only run physics while actually airborne
    if (z > 0 || z_speed > 0) {
        if (z > 0) z_speed -= gravity_val;
        z += z_speed;

        if (z <= 0) {
            z = 0;
            z_speed = 0;
            mask_index = msk_norm; // test landing with the ground mask

            if (place_meeting(x, y, obj_hurdle) || place_meeting(x, y, obj_wall)) {
                returning = true;
                return_x = start_x;
                return_y = start_y;
            }
        }
    }

    // Press (not hold) to jump
    if (_can_act && z == 0 && keyboard_check_pressed(vk_space)) {
        if (!solid_at(x, y)) {
            start_x = x;
            start_y = y;
            z_speed = 4;
        }
    }
}

// ==========================================
// 6. FACING & SPRITES
// ==========================================
if (facing != "hold_on") && (_can_act != false) {
    if (_in_x != 0)      facing = (_in_x > 0) ? "right" : "left";
    else if (_in_y != 0) facing = (_in_y > 0) ? "down"  : "up";

    var _table = (z > 0) ? jump_sprites : walk_sprites;
    sprite_index = returning ? spr_player_fall : (_table[$ facing] ?? sprite_index);

    if (_in_x == 0 && _in_y == 0 && !returning && z == 0) {
        image_speed = 0;
        image_index = 0;
    } else {
        image_speed = shift ? 1.2 : 1;
    }
}

image_xscale = 1;
image_yscale = 1;
image_angle  = 0;
image_alpha  = 1;

// ==========================================
// 7. INVULNERABILITY & BLINKING
// ==========================================
if (timer > 0) {
    timer--;
    invul = true;
    if ((timer mod 8) < 4) image_alpha = 0.3;
} else {
    invul = false;
}


if _can_act
{
	if (keyboard_check_pressed(ord("Q")) && !global.menuLocked && !instance_exists(obj_menu_player))
	{
		instance_create_depth(0, 0, -99999, obj_menu_player);
	}
}