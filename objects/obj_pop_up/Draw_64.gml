draw_set_alpha(0.75);
draw_set_color(c_black);
draw_rectangle(x1, y1, x2, y2, false);
draw_set_color(c_white);
draw_rectangle(x1, y1, x2, y2, true);

draw_rectangle_colour(x1, y1, x2, y2, c_black, c_black, c_black, c_black, false);
draw_rectangle_colour(x1, y1, x2, y2, c_white, c_white, c_white, c_white, true);

//Button Text
for (var i = 0; i < array_length(buttons); i++) {
	var curr = buttons[i];
	if (instance_exists(curr)) {
		draw_set_color(c_white);
		if (curr.hover){
			draw_set_alpha(0.25);
			draw_rectangle(x1, (curr.y - button_pad), x2, (curr.y + button_pad), false);
			draw_set_color(c_black);
		}
	
		draw_set_alpha(1);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(ft_debug);
		
		if (instance_exists(obj_button_controls) && curr.id == obj_button_controls.id) {
			if (state == DISPLAY.HELP) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, curr.button_text);
		}
		
		else if (instance_exists(obj_button_remap_fire) && curr.id == obj_button_remap_fire.id) {
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, curr.button_text);
		}
		else draw_text(curr.x, curr.y, curr.button_text);
	}
	
}