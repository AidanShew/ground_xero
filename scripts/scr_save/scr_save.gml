function scr_save(){
	var struct_json = json_stringify(obj_file.player_data);
	var player_file = file_text_open_write("player_profile.json");
	file_text_write_string(player_file, struct_json);
	file_text_close(player_file);
	
	show_debug_message("-+-+-+-FILE SAVE-+-+-+-");
}