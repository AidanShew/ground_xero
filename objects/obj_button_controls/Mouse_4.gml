// Inherit the parent event
event_inherited();

if (!obj_controls.visible) {
	obj_pop_up.next_state = DISPLAY.HELP;
	
	obj_controls.visible = true
}
else {
	obj_pop_up.next_state = DISPLAY.MAIN_OPTIONS;
	
	obj_controls.visible = false;
}

obj_pop_up.state = DISPLAY.TRANS;