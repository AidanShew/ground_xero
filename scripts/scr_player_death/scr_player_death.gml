function scr_player_death(){
	if (obj_points.points > obj_points.high_score) {
		obj_points.high_score = obj_points.points;
		
		obj_file.player_data.high_score = obj_points.high_score;
		
		scr_save();
		
		show_debug_message("....New High Score Saved.");
	}
	
	if (obj_points.chain > obj_file.player_data.chain) {
		obj_file.player_data.chain = obj_points.chain;
		scr_save();
		
		show_debug_message("....New Chain Record Saved.");
	}
	
	obj_points.points = 1;
	obj_points.chain = 0;
	obj_points.combo = 0;
	
	// "Handoff" that creates Death Screen object which prompts player to respawn or return to the menu.
	instance_create_layer(x,y,"Instances", obj_death_screen);
	instance_destroy(obj_player_thruster_left);
	instance_destroy(obj_player_thruster_right);
	instance_destroy(obj_player_guns);
	instance_destroy(obj_player);
}