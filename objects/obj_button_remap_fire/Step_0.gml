if (remap) {
	if (keyboard_check_pressed(vk_anykey)) {
		if (keyboard_lastkey != vk_escape) {
			obj_player_controls.fireismouse = false;
			obj_player_controls.ctrl_fire = keyboard_lastkey;
			show_debug_message("Remap Successful");
		}
		else show_debug_message("Aborted");
		remap = false;
	}
	
	if (mouse_check_button_pressed(mb_any)) {
		obj_player_controls.fireismouse = true;
		obj_player_controls.ctrl_fire = mouse_lastbutton;
		show_debug_message("Remap Successful");
		remap = false;
	}
}