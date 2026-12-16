// Inherit the parent event
event_inherited();

var temp_next_state = room == rm_menu ? DISPLAY.MAIN_OPTIONS : DISPLAY.PAUSE;

show_debug_message("Temp Next State: "+string(temp_next_state));

show_debug_message("Current State: "+string(obj_pop_up.state));

if (!obj_controls.visible) {
	audio_play_sound(snd_menu_confirm,0,false);
	obj_pop_up.next_state = DISPLAY.HELP
	
	obj_controls.visible = true
}
else {
	audio_play_sound(snd_menu_back,0,false);
	obj_pop_up.next_state = temp_next_state;
	
	obj_controls.visible = false;
}

obj_pop_up.state = DISPLAY.TRANS;