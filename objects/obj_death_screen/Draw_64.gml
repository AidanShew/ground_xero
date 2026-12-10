if (red_opacity >= 0.5 && !instance_exists(obj_button_respawn) && !instance_exists(obj_button_menu) && !instance_exists(obj_button_quit)) {

	draw_set_alpha(1);

	instance_create_layer(384, 576, "Instances", obj_button_respawn);
	obj_button_respawn.depth = -10000000;

	instance_create_layer(512, 736, "Instances", obj_button_menu);
	obj_button_menu.depth = -10000000;
	
	instance_create_layer(640, 896, "Instances", obj_button_quit);
	obj_button_quit.depth = -10000000;
}