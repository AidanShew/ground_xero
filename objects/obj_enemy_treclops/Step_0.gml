tre_polarity_switch();
tre_update_phase();

//show_debug_message("Treclops Health: "+string(enemy_health)+"/"+string(starting_enemy_health));
show_debug_message("Polarity Timer: "+string(polarity_timer));
show_debug_message("Attack Type: "+string(attack_type));
show_debug_message("Tre Polarity: "+string(red));
show_debug_message("Left Hand Polarity: "+string(obj_enemy_treclops_hand_left.red));
show_debug_message("Right Hand Polarity: "+string(obj_enemy_treclops_hand_right.red) + "\n");

switch (attack_type) {
	case (TRECLOPS_ATTACK.STAR):
		attack_star();
	break;
	
	case (TRECLOPS_ATTACK.PARTIAL_RAIN):
		attack_curtain_rain();
	break;	
	
	case (TRECLOPS_ATTACK.FULL_RAIN):
		if (rain_timer < offset) attack_full_rain(false);
	break;	
	
	case (TRECLOPS_ATTACK.DESPERATE):
		attack_star();
		attack_desperation();
		attack_desperation2();
	break;
}

switch (global.tre_phase) {
	case (TRECLOPS_PHASE.ONE):
		show_debug_message("Phase 1");
		tre_calibrate();
		if (fire) attack_type=TRECLOPS_ATTACK.STAR;
	break;
	
	case (TRECLOPS_PHASE.TWO):
		if (array_length(bullet_star) >= 0) {
			for (var i = 0; i < array_length(bullet_star); i++) {
				bullet_star[i].is_thrown = true;
				array_delete(bullet_star, i, 1);
				index--;
			}
		}
		throw_timer = 60;
		bullets_restocked = false;
		show_debug_message("STAR LENGTH: "+string(array_length(bullet_star)));
		show_debug_message("Phase 2");
		tre_calibrate();
		if (fire) attack_type=TRECLOPS_ATTACK.PARTIAL_RAIN;
	break;
	
	case (TRECLOPS_PHASE.THREE):
		show_debug_message("Phase 3");
		tre_calibrate();
		show_debug_message("STAR LENGTH: "+string(array_length(bullet_star)));
		if (fire) attack_type=TRECLOPS_ATTACK.STAR;
	break;
	
	case (TRECLOPS_PHASE.FOUR):
		show_debug_message("Phase 4");
		if (array_length(bullet_star) >= 0) {
			for (var i = 0; i < array_length(bullet_star); i++) {
				bullet_star[i].is_thrown = true;
				array_delete(bullet_star, i, 1);
				index--;
			}
		}
		tre_calibrate();
		if (fire) {
			if (instance_exists(obj_enemy_treclops_hand_right)&&(obj_enemy_treclops_hand_right.x<x-50||obj_enemy_treclops_hand_right.x>x+50)) attack_type=TRECLOPS_ATTACK.STAR;
			else attack_type=TRECLOPS_ATTACK.NONE;
		}
	break;
	
	case (TRECLOPS_PHASE.FIVE):
		show_debug_message("Phase 5");
		tre_calibrate();
		if (fire) {
			attack_type=TRECLOPS_ATTACK.DESPERATE;
		}
	break;
}
	