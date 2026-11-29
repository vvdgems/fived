part_system = part_system_create();
part_emitter = part_emitter_create(part_system);
part_type = part_type_create();

part_emitter_region(part_system, part_emitter, 0, display_get_width(), 0, display_get_height(), ps_shape_rectangle, ps_distr_linear);
part_emitter_stream(part_system, part_emitter, part_type, 2);

part_type_alpha3(part_type,0,0.25,0);
part_type_colour3(part_type,c_dkgrey,c_white,c_ltgray);
part_type_life(part_type, game_get_speed(gamespeed_fps)*2, game_get_speed(gamespeed_fps) * 5);
part_type_scale(part_type,4,4);
part_type_size(part_type, 0.25, 0.5, 0.01, 0.01);
part_type_gravity(part_type,0.01,irandom_range(0,360));
part_type_direction(part_type,0,359,10,30);