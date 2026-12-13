red_opacity+=0.01;

sprite_opacity-=clamp(0.1, 0, 1);

if (red_opacity >= 1 && !instance_exists(obj_pop_up)) {
	/*
	instance_deactivate_all(true);
	instance_activate_object(obj_button_menu)
	instance_activate_object(obj_button_quit)
	instance_activate_object(obj_button_respawn)
	*/
	instance_create_layer(x,y,"Instances", obj_pop_up);
	obj_pop_up.state = DISPLAY.TRANS;
	obj_pop_up.next_state = DISPLAY.DEATH;
	
}