var num_buttons = array_length(buttons) * 2;

switch (state) {
	case (DISPLAY.MAIN_OPTIONS):
	
		// (x1,y1) Are the coordinates for the top left corner of the box.
		var x1_target = room_width*0.35;
		var y1_target = room_height*0.75;
		
		// (x2,y2) Are the coordinates for the bottom right corner of the box.
		var x2_target = room_width*0.65;
		var y2_target = (y1_target) + (button_pad*num_buttons)
		
		x1 = clamp(x1-pu_speed, x1_target, x1);
		y1 = clamp(y1-pu_speed, y1_target, y1);
		x2 = clamp(x2+pu_speed, x2, x2_target);
		y2 = clamp(y2+pu_speed, y2, y2_target);
		
		// Adding room_height/2 and button_pad gives the middle of the first button.
		//	* I multiply the button pad by 3 to calculate the position of the next button because that would be the middle of the next button.
		//		* (Each button has a button pad on top and bottom)
		
		if (!instance_exists(obj_button_campaign)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad), "Instances", obj_button_campaign);
			array_push(buttons, obj_button_campaign);
		}
		if (!instance_exists(obj_button_playground)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*3), "Instances", obj_button_playground);
			array_push(buttons, obj_button_playground);
		}
		if (!instance_exists(obj_button_controls)) {
			instance_create_layer(room_width/2, (y1_target) + ((button_pad*5)), "Instances", obj_button_controls);
			array_push(buttons, obj_button_controls);
		}
		if (!instance_exists(obj_button_quit)) {
			instance_create_layer(room_width/2, (y1_target) + (button_pad*7), "Instances", obj_button_quit);
			array_push(buttons, obj_button_quit);
		}
		
	break;
	case (DISPLAY.HELP):
		x1 = clamp(x1-pu_speed, room_width*0.35, room_width*0.5);
		y1 = clamp(y1-pu_speed, room_height*0.5, room_height*0.5);
		x2 = clamp(x2+pu_speed, room_width/2, room_width*0.65);
		y2 = clamp(y2+pu_speed, room_width/2, (room_height*0.5)+(button_pad*(num_buttons)) );
	break;
	case(DISPLAY.TRANS):
		x1 = room_width * 0.5;
		y1 = room_height * 0.8;
		x2 = room_width * 0.5;
		y2 = room_height * 0.9;
		
		state = next_state;		
	break;		
}

//show_debug_message(array_length(buttons));