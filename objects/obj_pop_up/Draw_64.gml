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
		
		// For remapping buttons, they have alt text that appears after they're clicked.
		// For this to work as intended, if statement checks if conditions for alt text are active.
		else if (instance_exists(obj_button_remap_fire) && curr.id == obj_button_remap_fire.id) {
			// Converts fire control binding to string appropriately depending on if it's a mouse or key binding.
			var fire_key = obj_file.player_data.fireismouse ? string(obj_file.player_data.ctrl_fire) : string_upper(chr(obj_file.player_data.ctrl_fire));
			
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, "FIRE: "+ fire_key);
		}
		else if (instance_exists(obj_button_remap_switch) && curr.id == obj_button_remap_switch.id) {
			// Converts switch control binding to string appropriately depending on if it's a mouse or key binding.
			var switch_key = obj_file.player_data.switchismouse ? string(obj_file.player_data.ctrl_switch) : string_upper(chr(obj_file.player_data.ctrl_switch));
			
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, "SWITCH: "+ switch_key);
		}
		else draw_text(curr.x, curr.y, curr.button_text);
	}
	
}