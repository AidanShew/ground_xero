black_opacity += 0.01;

sprite_opacity -= clamp(0.1, 0, 1);

if (black_opacity >= 1 && !instance_exists(obj_pop_up)) {
	
	instance_create_layer(x,y,"Instances", obj_pop_up);
	obj_pop_up.state = DISPLAY.TRANS;
	obj_pop_up.next_state = DISPLAY.END;
	
}