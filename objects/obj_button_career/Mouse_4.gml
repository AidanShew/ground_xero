// Inherit the parent event
event_inherited();

var temp_next_state = room == rm_menu ? DISPLAY.MAIN_OPTIONS : DISPLAY.PAUSE;

if (obj_pop_up.state != DISPLAY.CAREER) {
	obj_pop_up.next_state = DISPLAY.CAREER
}
else {
	obj_pop_up.next_state = temp_next_state;
}

obj_pop_up.state = DISPLAY.TRANS;