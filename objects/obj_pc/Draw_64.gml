draw_set_font(fnt_csans);
var box_width = wrap_width + padding * 2;
var box_height = view_height + padding * 2;

if (surface_exists(text_surface)) {
    draw_surface_part(
        text_surface,
        0, scroll_y,
        wrap_width, view_height,
        330, 90
    );
}