// Inherit the parent event
event_inherited();

var temp_next_state = DISPLAY.MAIN_OPTIONS;

if (obj_pop_up.state != DISPLAY.GUILTS) {
	audio_play_sound(snd_menu_confirm,0,false);
	obj_pop_up.next_state = DISPLAY.GUILTS
}
else {
	audio_play_sound(snd_menu_back,0,false);
	obj_pop_up.next_state = temp_next_state;
}

obj_pop_up.state = DISPLAY.TRANS;