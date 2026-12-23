if (file_exists("player_profile.json")) {
	//file_delete("player_profile.json");
	
	// Loading a presaved player profile.
	
	var json_file = file_text_open_read("player_profile.json");
	var json = file_text_read_string(json_file);

	file_text_close(json_file);

	// Player Data struct holds player information that can be recalled at any time.
	player_data = json_parse(json);
	
	show_debug_message("FILE SAVE: Player Profile Loaded.");
	
}
else {
	// Initialization for a player's first time ever playing.
	
	player_data = {
		high_score: 0,
		chain: 0,
		
		achieve_one: false,
		achieve_two: false,
		achieve_three: false,
		achieve_four: false,
		
		fireismouse: false,
		switchismouse: false,
		upismouse: false,
		downismouse: false,
		leftismouse: false,
		rightismouse: false,
		
		ctrl_fire: ord("I"),
		ctrl_switch: ord("J"),
		ctrl_up: ord("W"),
		ctrl_down: ord("S"),
		ctrl_left: ord("A"),
		ctrl_right: ord("D")
	}
	
	var struct_json = json_stringify(player_data);
	var player_file = file_text_open_write("player_profile.json");
	file_text_write_string(player_file, struct_json);
	file_text_close(player_file);
	show_debug_message("FILE SAVE: Player Profile Created.");
}
