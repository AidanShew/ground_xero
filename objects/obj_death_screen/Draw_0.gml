draw_set_color(make_color_rgb(50, 0, 0));

draw_set_alpha(clamp(red_opacity, 0, 1));

draw_rectangle(0, 0, room_width, room_height, 0);


draw_set_color(make_color_rgb(255, 255, 255));
draw_set_halign(fa_center);
draw_set_font(font_clean);

draw_text(display_get_gui_width()*0.5, display_get_gui_height()*.4, "\"Behold, they are one people, and they have all one language, and this is only the beginning of what they will do.");
draw_text(display_get_gui_width()*0.5, display_get_gui_height()*.45, "And nothing that they propose to do will now be impossible for them. \"");