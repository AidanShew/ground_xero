if (room == rm_mission_one) {
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_font(font_angular);
	// Headers
	draw_text(264, room_height*0.25, "POINTS:");
	draw_text(264, room_height*0.50, "HIGH SCORE:");
	draw_text(264, room_height*0.75, "CHAIN:");
	draw_text(264, room_height*0.80, "COMBO:");
	
	// Lines	
	draw_line(264-50, (room_height*0.25)+15, 264+50, (room_height*0.25)+15);
	draw_line(264-75, (room_height*0.50)+15, 264+75, (room_height*0.5)+15);
	draw_line(264-90, (room_height*0.75)+15, 264+90, (room_height*0.75)+15);
	draw_line(264-100, (room_height*0.80)+15, 264+100, (room_height*0.80)+15);
	
	// Content
	draw_text(264, (room_height*0.25)+30, points);
	draw_text(264, (room_height*0.5)+30, high_score);
	draw_text(264, (room_height*0.75)+30, chain);
	draw_text(264, (room_height*0.80)+30, combo);
}