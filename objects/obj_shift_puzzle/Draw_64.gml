if (anim_progress > 0.01)
{
    var _descent_offset = (1 - anim_progress) * 80;
    var _y_base = 400 + _descent_offset;

    draw_set_alpha(0.5 * anim_progress);
    draw_set_color(c_black);
    
    draw_rectangle(480, _y_base, 708, _y_base + 80, false);
    draw_triangle(480, _y_base, 480, _y_base + 80, 408, _y_base + 80, false);
    
    draw_set_alpha(1.0 * anim_progress);
    draw_set_color(c_white);
    draw_set_font(fnt_keys);
    
    draw_text(475, _y_base + 18, "[ARROWS] - Move");
    draw_text(475, _y_base + 50, "[Z]&[X] - Rotate");
    
    draw_set_alpha(1.0);
}