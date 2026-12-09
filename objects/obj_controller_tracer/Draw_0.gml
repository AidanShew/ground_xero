if (warning_timer > 0) {
	if (t >= 2) t = 0;
	t+=0.05;
	
	if (warning_x != noone) draw_sprite(spr_warning, t, warning_x, room_height-150);
	if (warning_x2 != noone) draw_sprite(spr_warning, t, warning_x2, room_height-150);
}