if (visible) {
	draw_set_color(make_color_rgb(255, 255, 255));

	draw_set_halign(fa_left);
	draw_set_valign(fa_middle);

	draw_set_font(ft_title);
	draw_set_alpha(1);
	draw_text(160, 200, "CONTROLS");

	draw_set_font(ft_menu);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_text(160, 300, "Move");

	draw_text_ext_transformed(160, 330, move_control_string, 50, 700, 0.5, 0.5, 0);
	
	draw_text(160, 400, "Fire");
	draw_text_ext_transformed(160, 430, attack_control_string, 50, 700, 0.5, 0.5, 0);
	
	draw_text(160, 500, "Objective");
	draw_text_ext_transformed(160, 530, objective_string, 50, 700, 0.5, 0.5, 0);
}