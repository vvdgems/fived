for (var i = 0; i < array_length(shapes); i++) {
    var s = shapes[i];
    var base = (i == selected && !s.complete && active) ? c_yellow : c_grey;
    var col = merge_color(base, c_white, s.fade);

    draw_sprite_ext(s.sprite, 0, s.x, s.y, 0.9, 0.9, s.rot, col, 1);
	
    draw_sprite_ext(s.spriteGoal, 0, s.target_x, s.target_y, 0.9, 0.9, s.target_rot, c_white, 1);
}