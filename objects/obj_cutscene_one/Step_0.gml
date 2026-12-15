// If beginning cutscene already played, fade_out will be true
if (fade_out) {
	// If beginning animation is still fading out:
	fade_alpha += clamp(0.05, 0, 1);
	
	// If beginning animation has faded to black
	if (fade_alpha > 1) {
		
		// If line index hasn't iterated through the length of line_alpha:
		if (loaded != array_length(to_load)-1) {
			
			line_alpha[line_index] += clamp(0.01, 0, 1);
			
			// If line_alpha[line_index] is at least 1, the next line will be displayed		
			if (line_alpha[line_index] >= 1) {
				for (var i = 0; i < 2; i++) {
					sprite_prefetch(to_load[loaded]);
					loaded += clamp(1, 0, array_length(to_load)-1);
				}
				
				line_index += clamp(1, 0, array_length(line_alpha));
			}
		}
		else {
			line_alpha[array_length(line_alpha)-1] += clamp(0.01, 0, 1);
		}
	}
}