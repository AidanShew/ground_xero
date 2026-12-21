if (other.red == red) {
	obj_points.points*=1.005;
	
	array_delete(
		parent.bullet_collect, 
		array_get_index(parent.bullet_collect, id),
		1);
		
	//if (array_length(parent.bullet_collect) == 0) obj_points.combo += 1;
}
else scr_player_death();
	
instance_destroy(self);