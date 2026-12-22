// Inherit the parent event
event_inherited();

var temp_next_state = DISPLAY.GUILTS;

if (obj_pop_up.state != DISPLAY.VERSE) {
	audio_play_sound(snd_menu_confirm, 0, false);
	obj_pop_up.next_state = DISPLAY.VERSE;
	obj_pop_up.verse_state = 1;
}
else {
	audio_play_sound(snd_menu_back, 0, false);
	obj_pop_up.next_state = temp_next_state;
}

obj_pop_up.state = DISPLAY.TRANS;