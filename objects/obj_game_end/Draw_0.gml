draw_set_color(make_color_rgb(0, 0, 50));

draw_set_alpha(clamp(black_opacity, 0, 1));

draw_rectangle(0, 0, room_width, room_height, 0);


draw_set_color(make_color_rgb(255, 255, 255));
draw_set_halign(fa_center);
draw_set_font(font_debug);