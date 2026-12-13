if (room == rm_mission_one) {
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_font(Font3);
	draw_text(264, room_height*0.25, "POINTS:");

	draw_line(264-50, (room_height*0.25)+15, 264+50, (room_height*0.25)+15);
	draw_text(264, (room_height*0.25)+30, points);

	draw_text(264, room_height*0.5, "HIGH SCORE:");

	draw_line(264-75, (room_height*0.5)+15, 264+75, (room_height*0.5)+15);
	draw_text(264, (room_height*0.5)+30, high_score);
}