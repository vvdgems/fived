
obj_player.canmove = false;
if (instance_exists(obj_textbox))
{
    obj_player.canmove = false;
    exit; // Stops code from reading the next scene indices
}

// 2. Otherwise, run your normal cutscene tick/logic
// (Depending on how she set it up, this is usually where User Event 0 is called)

script_execute_alt(current_scene[0], current_scene_array)
