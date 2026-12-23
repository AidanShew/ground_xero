instance_destroy(other);

var sound=choose(snd_explosion_normal, snd_explosion_high, snd_explosion_low, snd_explosion_lower);
audio_play_sound(sound, 1, false);
	
	
if (other.red == self.red) {
	if (move_type == MOVE.CIRCUIT_LEFT || move_type == MOVE.CIRCUIT_RIGHT) {
		// Damage is perfection for Circuit move type, DO NOT TOUCH, unless important.
		enemy_health -= (other.damage + 0.17);
	}
	else enemy_health -= other.damage;
}

if (enemy_health<=0) {
	obj_points.points += 50;
	obj_points.enemies_killed += 1;
	
	if (move_type==MOVE.REVOLVER_RIGHT) {
		array_delete(obj_controller_revolver_right.revolver_soldiers, array_get_index(obj_controller_revolver_right.revolver_soldiers, id), 1);
	}
	else if (move_type==MOVE.REVOLVER_LEFT) {
		array_delete(obj_controller_revolver_left.revolver_soldiers, array_get_index(obj_controller_revolver_left.revolver_soldiers, id), 1);
	}
	
	var bullet_p = instance_create_layer(x,y,"Instances", obj_bullet_collect_parent);
	bullet_p.red = red;	
	
	instance_create_layer(x,y,"Instances", obj_explosion);
	
	instance_destroy(self);
}