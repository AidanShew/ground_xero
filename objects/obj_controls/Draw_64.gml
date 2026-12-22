if (visible) {
	draw_set_color(make_color_rgb(255, 255, 255));

	draw_set_halign(fa_left);
	draw_set_valign(fa_middle);

	draw_set_font(font_title);
	draw_set_alpha(1);
	draw_text(160, 200, "CONTROLS");

	draw_set_font(font_menu);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	
	draw_text(160, 300, "OBJECTIVE");
	draw_text_ext_transformed(160, 350, objective_string, 50, 700, 0.5, 0.5, 0);
}