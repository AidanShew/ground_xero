// Inherit the parent event
event_inherited();

var temp_next_state = room == rm_menu ? DISPLAY.MAIN_OPTIONS : DISPLAY.PAUSE;

if (obj_pop_up.state != DISPLAY.CAREER) {
	audio_play_sound(snd_menu_confirm,0,false);
	obj_pop_up.next_state = DISPLAY.CAREER
}
else {
	audio_play_sound(snd_menu_back,0,false);
	obj_pop_up.next_state = temp_next_state;
}

obj_pop_up.state = DISPLAY.TRANS;