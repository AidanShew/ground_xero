var num_buttons = array_length(buttons) * 2;

var pu_speed = 15;

// (x1,y1) Are the coordinates for the top left corner of the box.
var x1_target = room_width*0.35;
var y1_target = room_height*0.65;
		
// (x2,y2) Are the coordinates for the bottom right corner of the box.
var x2_target = room_width*0.65;
var y2_target = (y1_target) + (button_pad*num_buttons)



switch (state) {
	// For Main Menu: 
	case (DISPLAY.MAIN_OPTIONS):
		//	----- Create Box -----
	
		x1 = clamp(x1-pu_speed, x1_target, x1);
		y1 = clamp(y1-pu_speed, y1_target, y1);
		x2 = clamp(x2+pu_speed, x2, x2_target);
		y2 = clamp(y2+pu_speed, y2, y2_target);
		
		// Adding room_height/2 and button_pad gives the middle of the first button.
		//	* I multiply the button pad by 3 to calculate the position of the next button because that would be the middle of the next button.
		//		* (Each button has a button pad on top and bottom)
	
		//	----- Create Buttons -----
		
		if (!instance_exists(obj_button_campaign)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad), "Instances", obj_button_campaign);
			array_push(buttons, obj_button_campaign);
		}
		if (!instance_exists(obj_button_playground)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*3), "Instances", obj_button_playground);
			array_push(buttons, obj_button_playground);
		}
		if (!instance_exists(obj_button_guilts)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad*5)), "Instances", obj_button_guilts);
			array_push(buttons, obj_button_guilts);
		}
		if (!instance_exists(obj_button_career)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad*7)), "Instances", obj_button_career);
			array_push(buttons, obj_button_career);
		}
		if (!instance_exists(obj_button_controls)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad*9)), "Instances", obj_button_controls);
			array_push(buttons, obj_button_controls);
		}
		if (!instance_exists(obj_button_quit)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*11), "Instances", obj_button_quit);
			array_push(buttons, obj_button_quit);
		}
		
	break;
	
	
	
	
	// For Controls Screen: 
	case (DISPLAY.HELP):
		//	----- Create Box -----
		var y1_options_target= room_height*0.5;
		var y2_options_target = (y1_options_target) + (button_pad*num_buttons)
		var pu_options_speed = 30;
		
		x1 = clamp(x1-pu_options_speed, x1_target, x1);
		y1 = clamp(y1-pu_options_speed, y1_options_target, y1);
		x2 = clamp(x2+pu_options_speed, x2, x2_target);
		y2 = clamp(y2+pu_options_speed, y2, y2_options_target);
		
		//	----- Create Buttons -----
		
		if (!instance_exists(obj_button_remap_fire)) {
			instance_create_layer(room_width/2, (y1_options_target) + (button_pad*1), "Instances", obj_button_remap_fire);
			array_push(buttons, obj_button_remap_fire);
		}
		
		if (!instance_exists(obj_button_remap_switch)) {
			instance_create_layer(room_width/2, (y1_options_target) + (button_pad*3), "Instances", obj_button_remap_switch);
			array_push(buttons, obj_button_remap_switch);
		}
		
		if (!instance_exists(obj_button_remap_up)) {
			instance_create_layer(room_width/2, (y1_options_target) + (button_pad*5), "Instances", obj_button_remap_up);
			array_push(buttons, obj_button_remap_up);
		}
		
		if (!instance_exists(obj_button_remap_down)) {
			instance_create_layer(room_width/2, (y1_options_target) + (button_pad*7), "Instances", obj_button_remap_down);
			array_push(buttons, obj_button_remap_down);
		}
		
		if (!instance_exists(obj_button_remap_left)) {
			instance_create_layer(room_width/2, (y1_options_target) + (button_pad*9), "Instances", obj_button_remap_left);
			array_push(buttons, obj_button_remap_left);
		}
		
		if (!instance_exists(obj_button_remap_right)) {
			instance_create_layer(room_width/2, (y1_options_target) + (button_pad*11), "Instances", obj_button_remap_right);
			array_push(buttons, obj_button_remap_right);
		}
		
		if (!instance_exists(obj_button_delete)) {
			instance_create_layer(room_width/2, (y1_options_target) + ((button_pad)*13), "Instances", obj_button_delete);
			array_push(buttons, obj_button_delete);
		}
		
		if (!instance_exists(obj_button_controls)) {
			instance_create_layer(room_width/2, (y1_options_target) + ((button_pad)*15), "Instances", obj_button_controls);
			array_push(buttons, obj_button_controls);
		}
	break;
	
	
	
	
	// For Career Display: 
	case (DISPLAY.CAREER):
		//	----- Create Box -----
		var y2_career_target = (y1_target) + (button_pad*8)
		
		x1 = clamp(x1-pu_speed, x1_target, x1);
		y1 = clamp(y1-pu_speed, y1_target, y1);
		x2 = clamp(x2+pu_speed, x2, x2_target);
		y2 = clamp(y2+pu_speed, y2, y2_career_target);
		
		//	----- Create Buttons -----
		
		//y1_target = room_height*0.65
		
		if (!instance_exists(obj_button_career)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*7), "Instances", obj_button_career);
			array_push(buttons, obj_button_career);
		}
	break;
	
	
	
	
	
	// For Death Screen:
	case (DISPLAY.DEATH):
		// ----- Create Box -----
		
		x1 = clamp(x1-pu_speed, x1_target, x1);
		y1 = clamp(y1-pu_speed, y1_target, y1);
		x2 = clamp(x2+pu_speed, x2, x2_target);
		y2 = clamp(y2+pu_speed, y2, y2_target);
		
		//	----- Create Buttons -----
		
		if (!instance_exists(obj_button_respawn)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad)), "Instances", obj_button_respawn);
			array_push(buttons, obj_button_respawn);
		}
		if (!instance_exists(obj_button_menu)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad)*3), "Instances", obj_button_menu);
			array_push(buttons, obj_button_menu);
		}
		if (!instance_exists(obj_button_quit)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*5), "Instances", obj_button_quit);
			array_push(buttons, obj_button_quit);
		}
	break;
	
	
	
	
	// For Options Screen: 
	case (DISPLAY.OPTIONS):
		//	----- Create Box -----
		
		x1 = clamp(x1-pu_speed, x1_target, x1);
		y1 = clamp(y1-pu_speed, y1_target, y1);
		x2 = clamp(x2+pu_speed, x2, x2_target);
		y2 = clamp(y2+pu_speed, y2, y2_target);
		
		//	----- Create Buttons -----
		
		if (!instance_exists(obj_button_controls)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad)), "Instances", obj_button_controls);
			array_push(buttons, obj_button_controls);
		}
		if (!instance_exists(obj_button_menu)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad)*3), "Instances", obj_button_menu);
			array_push(buttons, obj_button_menu);
		}
		if (!instance_exists(obj_button_quit)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*5), "Instances", obj_button_quit);
			array_push(buttons, obj_button_quit);
		}
	break;
	
	
	
	
	
	// For Pause Screen: 
	case (DISPLAY.PAUSE):
		//	----- Create Box -----
		
		x1 = clamp(x1-pu_speed, x1_target, x1);
		y1 = clamp(y1-pu_speed, y1_target, y1);
		x2 = clamp(x2+pu_speed, x2, x2_target);
		y2 = clamp(y2+pu_speed, y2, y2_target);
		
		//	----- Create Buttons -----
		
		if (!instance_exists(obj_button_controls)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad)), "Instances", obj_button_controls);
			array_push(buttons, obj_button_controls);
		}
		if (!instance_exists(obj_button_menu)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad)*3), "Instances", obj_button_menu);
			array_push(buttons, obj_button_menu);
		}
		if (!instance_exists(obj_button_quit)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*5), "Instances", obj_button_quit);
			array_push(buttons, obj_button_quit);
		}
	break;
	
	
	
	
	// For removing the menu:
	case(DISPLAY.DESTROY):
	// For Transitioning to another menu (Such as going from main menu -> controls:
	case(DISPLAY.TRANS):
		x1 = room_width * 0.5;
		y1 = room_height * 0.8;
		x2 = room_width * 0.5;
		y2 = room_height * 0.9;
		
		for (var i = 0; i < array_length(buttons); i++) {
			instance_destroy(buttons[i]);
		}
		
		buttons = [];
		
		if (state == DISPLAY.DESTROY) instance_destroy();
		else state = next_state == noone ? DISPLAY.MAIN_OPTIONS : next_state;
	break;		
}

//show_debug_message(array_length(buttons));