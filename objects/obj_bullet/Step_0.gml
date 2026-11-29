// --- 1. FLY INTENT (Wave Motion) ---
if (intent == "fly")
{
	xx += lengthdir_x(forward_speed, direction);
	yy += lengthdir_y(forward_speed, direction);

	t = (t + increment) mod 360; 

	shift = amplitude * dsin(t); 

	x = xx + lengthdir_x(shift, image_angle + 90);
	y = yy + lengthdir_y(shift, image_angle + 90);
}


if (intent == "track")
{
    if (!has_run) 
    {
        // Optional initial movement phase
        if (abs(y - y_target) > 0.5) 
        {
            y = lerp(y, y_target, 0.1);
        } 
        else 
        {
            y = y_target;
            has_run = true;
        }
    } 
    else 
    {
        // Move outward along each bullet's unique radial direction
        direction = move_direction; 
        speed = 3;
    }
}

if (intent == "spin_beam") {
    if (!instance_exists(owner)) {
        instance_destroy();
        exit;
    }

    beam_angle += spin_speed;

    // Stay attached to the spawner and rotate around it
    x = owner.x;
    y = owner.y;
    direction = beam_angle;
    image_angle = beam_angle;
}
if (intent == "spin_warning") {
    if (!instance_exists(owner)) {
        instance_destroy();
        exit;
    }

    // Stay attached and hold the starting angle (no spinning yet)
    x = owner.x;
    y = owner.y;
    direction = beam_angle;
    image_angle = beam_angle;

    // Flicker, speeding up as the beam gets close
    var _flicker_speed = lerp(0.4, 1.2, 1 - (warn_timer / 60));
    image_alpha = 0.3 + 0.2 * sin(warn_timer * _flicker_speed);

    warn_timer--;
    if (warn_timer <= 0) {
        // Switch to the real beam
        intent = "spin_beam";
        image_alpha = 1;
        image_yscale = full_yscale;
        alarm[1] = beam_duration;   // starts the destroy countdown now
    }
}

// --- 3. LIFETIME TIMER ---
timer--;
if (timer <= 0) 
{
	instance_destroy();
}