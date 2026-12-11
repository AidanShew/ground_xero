red_opacity+=0.01;

sprite_opacity-=clamp(0.1, 0, 1);

if (red_opacity >= 1) {
	instance_deactivate_all(true);
	instance_activate_object(obj_button_menu)
	instance_activate_object(obj_button_quit)
	if (instance_exists(obj_button_respawn)) instance_activate_object(obj_button_respawn)
}