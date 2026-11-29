draw_sprite_ext(sprite_index, image_index, x, y - z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

if (battleON && !instance_exists(obj_textbox) && instance_exists(obj_enemy_parent))
{
    draw_sprite_tiled_ext(spr_dark, 0, 0, 0, 1, 1, c_white, 0.25);
    
    if (distance_to_object(obj_enemy_parent) <= 50) 
    {
        var _obj = instance_nearest(x, y, obj_enemy_parent);
        dim = true;
        draw_sprite(spr_square, 0, _obj.x + _obj.sprite_width / 2, _obj.y + _obj.sprite_height / 2);
        draw_line_width(x, y, _obj.x + _obj.sprite_width / 2, _obj.y + _obj.sprite_height / 2, 2);
    }else{dim = false;};
}

if (battleON && !instance_exists(obj_textbox) && !instance_exists(obj_enemy_parent))
{
    draw_sprite_tiled_ext(spr_dark, 0, 0, 0, 1, 1, c_white, 0.25);
}