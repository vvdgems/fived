
switch (state) {

    case PAPER_STATE.IDLE:
        sprite_index = spr_shithead_normal;
		image_xscale = 1;
        break;
		
	case PAPER_STATE.SAD:
        bob_timer += 0.05;
        y = base_y + sin(bob_timer) * bob_amp;
		sprite_index = spr_shithead_sad;
		image_xscale = 1;
        break;

    case PAPER_STATE.SHAKE:
        x = base_x + random_range(-shake_amount, shake_amount);
        y = base_y + random_range(-shake_amount, shake_amount);
		sprite_index = spr_shithead_shake;
		image_xscale = 1;
        break;
		
	case PAPER_STATE.SHAKEN:
        x = base_x + random_range(-shake_amount, shake_amount);
        y = base_y + random_range(-shake_amount, shake_amount);
		sprite_index = spr_shithead_nervouser;
		image_xscale = 1;
        break;

    case PAPER_STATE.BOB:
        bob_timer += bob_speed;
        y = base_y + sin(bob_timer) * bob_amp;
		sprite_index = spr_shithead_sin;
		image_xscale = 1;
        break;
		
	case PAPER_STATE.POWER:
        bob_timer += bob_speed;
		x = base_x + random_range(-shake_amount, shake_amount);
        y = base_y + sin(bob_timer) * (bob_amp * 2);
		sprite_index = spr_shithead_power;
		image_xscale = 1;
        break;

    case PAPER_STATE.SPIN:
        spin_angle += spin_speed;
        sprite_index = spr_shithead_spin;
        image_xscale = base_xscale * cos(spin_angle);
        break;
		
	case PAPER_STATE.NERV:
        spin_angle += 0.02;
        sprite_index = spr_shithead_nerv;
        image_xscale = base_xscale * cos(spin_angle);
        break;
}