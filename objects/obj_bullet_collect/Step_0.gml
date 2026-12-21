var homing_timer = parent.homing_timer;
red = parent.red;
sprite_index= red ? spr_bullet_collect_red : spr_smll_blue_bullet;

speed = clamp(speed+0.5, 5, 12);

if (instance_exists(obj_player)) {
	if (homing_timer-- > 0) {
		direction = point_direction(x,y, obj_player.x, obj_player.y);
	}
	
}