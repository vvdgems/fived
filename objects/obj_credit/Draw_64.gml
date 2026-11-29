var _cx = display_get_gui_width() / 2;
var _cy = display_get_gui_height() / 2;

draw_sprite(spr_logo, 0, _cx, _cy);

draw_set_font(fnt_normal);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

var _text_y = _cy + (sprite_get_height(spr_logo) / 2) + 16;
draw_text(_cx, _text_y, "created by vvdgems");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
