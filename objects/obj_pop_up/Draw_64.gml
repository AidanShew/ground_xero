
// x1: room_width*0.25, y1: room_height*0.25
// x2: room_width*0.75, y2: room_height*0.75
/*
for (var i = 0; i < array_length(buttons); i++) {
	draw_set_alpha(1);
	var curr = buttons[i];
	draw_set_color(c_white);
	draw_text((curr.x + curr.w)/2, (curr.y + curr.h)/2, curr.label);
	draw_set_color(c_blue);
	draw_rectangle(curr.x, curr.y, curr.w, (curr.y + button_pad), false);

}
*/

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

		draw_text(curr.x, curr.y, curr.button_text);
	}
	
}