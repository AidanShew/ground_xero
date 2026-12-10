if (red_opacity >= 0.5 && !instance_exists(obj_button_menu) && !instance_exists(obj_button_quit)) {

	draw_set_alpha(1);
	
	if (!instance_exists(obj_button_respawn) && room == rm_mission_one){
		instance_create_layer(1376, 960, "Instances", obj_button_respawn);
		obj_button_respawn.depth = -10000000;
	}

	instance_create_layer(480, 800, "Instances", obj_button_menu);
	obj_button_menu.depth = -10000000;
	
	instance_create_layer(544, 960, "Instances", obj_button_quit);
	obj_button_quit.depth = -10000000;
}