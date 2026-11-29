function input_steps(){
        right   = keyboard_check(ord("D"));
        left    = keyboard_check(ord("A"));
        up      = keyboard_check(ord("W"));
		down    = keyboard_check(ord("S"));
        shift   = keyboard_check(vk_shift);
        
		actionKey = keyboard_check_pressed(ord("Q"));
}