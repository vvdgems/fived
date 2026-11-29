if (instance_exists(obj_player)) {
    if (talk_lockout > 0) talk_lockout--;

    var _dist = distance_to_object(obj_player);
    var _textbox_active = instance_exists(obj_textbox);

    if (_dist <= interact_radius) {
        if (can_talk && !_textbox_active && talk_lockout <= 0) {
            var _text = instance_create_depth(0, 0, 9999, obj_textbox);
            _text.dialogue = dialogue;
            _text.dialogue_index = dialogue_index;
            _text.post_talk_event = post_talk_event;
            _text.pt_which = pt_which;
            _text.pt_argument_one = pt_argument_one;
            _text.pt_argument_two = pt_argument_two;
            _text.pt_argument_three = pt_argument_three;
            can_talk = false;
        }

        if (my_prompt == noone) {
            my_prompt = instance_create_depth(x, y, depth + 1, obj_talktome);
        }
    } else {
        can_talk = true;

        if (my_prompt != noone && instance_exists(my_prompt)) {
            my_prompt.state = "dying";
            my_prompt.target_y = my_prompt.floor_y;
            my_prompt = noone;
        }
    }
}

if (image_alpha == 0) instance_destroy();