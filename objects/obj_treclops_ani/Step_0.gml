switch (state) {
	case (ANI.FLY_UP):
		if (point_distance(x,y, room_width/2, room_height/2) > 15) {
			y-=2;
		}
		else if (timer_float <= 0) {
			timer_float = 120;
			
			state = ANI.FLY_IN;
		}
		else timer_float--;
	break;
	
	case (ANI.FLY_IN):
		if (y <= -250 && timer_float <= 0) {
			scr_create_enemy_treclops();
			
			instance_destroy(self);			
		}
		else if (y > -250) {
			y-=35;
			
			sprite_scale = clamp(sprite_scale+0.01, 0, 1);
		}
		else timer_float--;
	break;
}