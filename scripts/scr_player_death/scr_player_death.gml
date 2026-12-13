function scr_player_death(){
	if (obj_points.points > obj_points.high_score) {
		obj_points.high_score = obj_points.points;
	}
	obj_points.points = 1;
	
	// "Handoff" that creates Death Screen object which prompts player to respawn or return to the menu.
	instance_create_layer(x,y,"Instances", obj_death_screen);
	instance_destroy(obj_player_thruster_left);
	instance_destroy(obj_player_thruster_right);
	instance_destroy(obj_player_guns);
	instance_destroy(obj_player);
}