if (battleON == true) && !instance_exists(obj_textbox) {
		draw_sprite_ext(spr_textbox,0,390,320,18,6,0,c_white,0.5);
	
	    draw_set_font(fnt_normal);
	    draw_set_halign(fa_center);
	    draw_set_valign(fa_middle);
		if !instance_exists(obj_enemy_parent) {
			draw_text(515, 366, "No enemies.");
		}else{
			draw_text(515, 366, "Choose An Attack!");
		}
    
	    var spr_x = 544;
	    var spr_y = 384;
    
	    var o_spr_x = 416;
	    var o_spr_y = 384;
	    if (cooldown > 0) {
	        spr_alpha = 0.01 + (0.99 * (1 - (cooldown / 30))); // You can also use a smooth fade: 0.4 + (0.6 * (1 - (cooldown / 30)))
	    }
    
	    draw_sprite_ext(spr_attack_two, 0, spr_x, spr_y, 1, 1, 0, c_white, spr_alpha);
	    draw_sprite_ext(spr_attack_one, 0, o_spr_x, o_spr_y, 1, 1, 0, c_white, spr_alpha);
    
	    if (cooldown > 0) {
	        cooldown--;
	    }
    
		if (!dim) //bruh i accidentally named it wrong
		{
			spr_alpha = 0.5;
		}else if (cooldown = 0) {spr_alpha = 1;};
	    draw_text(515, (366-24), "Sanity: " + string(sanity));
}