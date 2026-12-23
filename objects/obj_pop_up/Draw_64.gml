draw_set_alpha(alpha_box);

draw_rectangle_colour(x1, y1, x2, y2, c_black, c_black, c_black, c_black, false);
draw_rectangle_colour(x1, y1, x2, y2, c_white, c_white, c_white, c_white, true);

switch (state) {
	// Displaying Death Text.
	case (DISPLAY.DEATH):
		draw_set_alpha(alpha_text);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(font_debug_big);
		draw_set_color(c_white);
		draw_text(room_width*0.5, room_height*0.25, "YOU DIED");
	break;
	
	case (DISPLAY.END):
		draw_set_alpha(alpha_text);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(font_debug_big);
		draw_set_color(c_white);
		draw_text(room_width*0.5, room_height*0.25, "GROUND XERO: COMPLETE");
		
		draw_set_font(font_debug);
		draw_text(room_width/2, (room_height*0.3) + ((button_pad)), "HIGH SCORE: "+string(obj_file.player_data.high_score));
		draw_text(room_width/2, (room_height*0.3) + ((button_pad)*3), "BEST CHAIN: "+string(obj_file.player_data.chain));
		draw_text(room_width/2, (room_height*0.3) + ((button_pad)*5), "BULLETS FIRED: "+string(obj_points.bullets_fired));
		draw_text(room_width/2, (room_height*0.3) + ((button_pad)*7), "ENEMIES KILLED: "+string(obj_points.enemies_killed));
		
		draw_set_font(font_debug_big);
		draw_text(room_width/2, (room_height*0.3) + ((button_pad)*9), "RANK: ...");
	break;	
	
	// Displaying career stats (High Score, Best Chain).
	case (DISPLAY.CAREER):
		draw_set_alpha(alpha_text);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(font_debug);
	
		draw_text(room_width/2, (room_height*0.65) + ((button_pad)), "HIGH SCORE: "+string(obj_file.player_data.high_score));
		draw_text(room_width/2, (room_height*0.65) + ((button_pad)*3), "BEST CHAIN: "+string(obj_file.player_data.chain));
	break;
	
	// Displaying verses.
	case (DISPLAY.VERSE):
		draw_set_alpha(alpha_text);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(font_debug_big);
		
		var verse = noone;
	
		var y1_verse_target = room_height*0.25;
		var x1_verse_target = room_width*0.15;
		var x2_verse_target = room_width*0.85;
	
		switch (verse_state) {
			case (1):
				if (!obj_file.player_data.achieve_one) verse = locked_verses[verse_state-1];
				else verse = verses[verse_state-1];
			break;
			
			case (2):
				if (!obj_file.player_data.achieve_two) verse = locked_verses[verse_state-1];
				else verse = verses[verse_state-1];
			break;
			
			case (3):
				if (!obj_file.player_data.achieve_three) verse = locked_verses[verse_state-1];
				else verse = verses[verse_state-1];
			break;
			
			case (4):
				if (!obj_file.player_data.achieve_four) verse = locked_verses[verse_state-1];
				else verse = verses[verse_state-1];
			break;
		}
		
		draw_text_ext(room_width*0.5, room_height*0.5, verse, 40, ((room_width*0.85)-(room_width*0.15)) );
	break;
}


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
	
		draw_set_alpha(alpha_text);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(font_debug);
		
		// Controls Button
		if (instance_exists(obj_button_controls) && curr.id == obj_button_controls.id) {
			if (state == DISPLAY.HELP) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, curr.button_text);
		}
		
		// Career Button
		else if (instance_exists(obj_button_career) && curr.id == obj_button_career.id) {
			if (state == DISPLAY.CAREER) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, curr.button_text);
		}
		
		// Guilts Button
		else if (instance_exists(obj_button_guilts) && curr.id == obj_button_guilts.id) {
			if (state == DISPLAY.GUILTS) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, curr.button_text);
		}
		
		// Verse Button
		else if ((instance_exists(obj_button_verse_one) && curr.id == obj_button_verse_one.id) ||
		(instance_exists(obj_button_verse_two) && curr.id == obj_button_verse_two.id) ||
		(instance_exists(obj_button_verse_three) && curr.id == obj_button_verse_three.id) ||
		(instance_exists(obj_button_verse_four) && curr.id == obj_button_verse_four.id)) {
			if (state == DISPLAY.VERSE) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, curr.button_text);
		}
		
		
		
		// For remapping buttons, they have alt text that appears after they're clicked.
		// For this to work as intended, if statement checks if conditions for alt text are active.
		else if (instance_exists(obj_button_remap_up) && curr.id == obj_button_remap_up.id) {
			// Converts fire control binding to string appropriately depending on if it's a mouse or key binding.
			var up_key = obj_file.player_data.upismouse ? string(obj_file.player_data.ctrl_up) : string_upper(chr(obj_file.player_data.ctrl_up));
			
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, "UP: "+ up_key);
		}
		
		
		
		
		else if (instance_exists(obj_button_remap_down) && curr.id == obj_button_remap_down.id) {
			// Converts fire control binding to string appropriately depending on if it's a mouse or key binding.
			var down_key = obj_file.player_data.downismouse ? string(obj_file.player_data.ctrl_down) : string_upper(chr(obj_file.player_data.ctrl_down));
			
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, "DOWN: "+ down_key);
		}
		
		
		
		
		else if (instance_exists(obj_button_remap_left) && curr.id == obj_button_remap_left.id) {
			// Converts fire control binding to string appropriately depending on if it's a mouse or key binding.
			var left_key = obj_file.player_data.leftismouse ? string(obj_file.player_data.ctrl_left) : string_upper(chr(obj_file.player_data.ctrl_left));
			
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, "LEFT: "+ left_key);
		}
		
		
		
		
		else if (instance_exists(obj_button_remap_right) && curr.id == obj_button_remap_right.id) {
			// Converts fire control binding to string appropriately depending on if it's a mouse or key binding.
			var right_key = obj_file.player_data.rightismouse ? string(obj_file.player_data.ctrl_right) : string_upper(chr(obj_file.player_data.ctrl_right));
			
			if (curr.remap) draw_text(curr.x, curr.y, curr.button_text_alt);
			else draw_text(curr.x, curr.y, "RIGHT: "+ right_key);
		}
		
		
		
		
		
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