function scr_game_end(){
	if (obj_points.points > obj_points.high_score) {
		// Saves high score to player profile.
		obj_file.player_data.high_score = obj_points.points;
		scr_save();
		
		show_debug_message("....New High Score Saved.");
	}
	
	if (obj_points.chain > obj_file.player_data.chain) {
		// Saves high chain to player profile.
		obj_file.player_data.chain = obj_points.chain;
		scr_save();
		
		show_debug_message("....New Chain Record Saved.");
	}
	
	// Resets points and chain for next game.
	obj_points.points = 1;
	obj_points.chain = 0;
	obj_points.combo = 0;
	
	obj_points.bullets_fired = obj_player.bullets_fired;	
	
	// "Handoff" that creates Death Screen object which prompts player to respawn or return to the menu.
	instance_create_layer(x,y,"Instances", obj_game_end);
	if (instance_exists) {
		instance_destroy(obj_player_thruster_left);
		instance_destroy(obj_player_thruster_right);
		instance_destroy(obj_player_guns);
		instance_destroy(obj_player);
	}
}