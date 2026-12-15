if (remap) {
	if (keyboard_check_pressed(vk_anykey)) {
		if (keyboard_lastkey != vk_escape) {
			obj_player_controls.fireismouse = false;
			obj_player_controls.ctrl_fire = keyboard_lastkey;
			show_debug_message("Key Remapping Successful");
			
			obj_file.player_data.fireismouse = false;
			obj_file.player_data.ctrl_fire = keyboard_lastkey;
			var struct_json = json_stringify(obj_file.player_data);
			var player_file = file_text_open_write("player_profile.json");
			file_text_write_string(player_file, struct_json);
			file_text_close(player_file);
		
			show_debug_message("FILE SAVE: Player Controls Saved.");
			return;
		}
		else show_debug_message("Aborted");
		remap = false;
		return;
	}
	
	if (mouse_check_button_pressed(mb_any)) {
		obj_player_controls.fireismouse = true;
		obj_player_controls.ctrl_fire = mouse_lastbutton;
		show_debug_message("Mouse Remapping Successful");
		remap = false;
		
		obj_file.player_data.fireismouse = true;
		obj_file.player_data.ctrl_fire = mouse_lastbutton;
		var struct_json = json_stringify(obj_file.player_data);
		var player_file = file_text_open_write("player_profile.json");
		file_text_write_string(player_file, struct_json);
		file_text_close(player_file);
		
		show_debug_message("FILE SAVE: Player Controls Saved.");
		return;
	}
}
show_debug_message("OBJ FILE?: "+string(instance_exists(obj_file)));