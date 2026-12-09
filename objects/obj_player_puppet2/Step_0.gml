if (go==true) {
	image_alpha=1;
	x=xstart;
	
	if (x == xstart) {
		if (y<-5) {
			switch (rm) {
				case ("horde"):
					room_goto(rm_horde);
					break;
				case ("story"):
					room_goto(rm_cutscene_intro);
					break;
			}
			instance_destroy();
		}
		else {
			y-=15;
		}
	}
}

else {
	if (y >= (room_height*0.5) + 150) y--;
	
	else if (point_distance(x, y, x, (room_height*0.5)+150)<50) y-=0.1;
	
	else {
		switch (index) {
			case(0):
			if (x>=xstart+50) { index=1; }
			else { 
				if (point_distance(x,y,xstart+50,y)<10) {
					sprite_index=spr_player_puppet2;
					x++;
				}
				else if (point_distance(x,y,xstart+50,y)<25) {
					sprite_index=spr_player_puppet2_right;
					x++;
				}
				else {
					sprite_index=spr_player_puppet2_right;
					x+=1.5;
				}
			}
			break;
			
			case(1):
				if (x<=xstart-50) { index=0; }
				else { 
					if (point_distance(x,y,xstart-50,y)<10) {
						sprite_index=spr_player_puppet2;
						x--;
					}
					else if (point_distance(x,y,xstart-50,y)<25) {
						sprite_index=spr_player_puppet2_left;
						x--;
					}
					else {
						sprite_index=spr_player_puppet2_left;
						x-=1.5;
					}
				}
			break;
		}
	}
}