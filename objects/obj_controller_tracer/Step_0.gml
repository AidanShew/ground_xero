switch (tracer_phase) {
	case (1):
		warning_timer = noone;
		if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_CENTER, 2, 15);
		}
		
	break;
	
	case (2):
		warning_timer = noone;	
		if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_LEFT, 2, 17);
		}
	break;
	
	case (3):
		warning_timer = noone;
		if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_RIGHT, 2, 20);
		}
	break;
	
	case (4):
		if (warning_timer > 0) {
			warning_x = 960;
			warning_x2 = noone;
			warning_timer--;
		}
		else if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_CENTER, 2, 22);
		}
	break;	
	
	case (5):
		if (warning_timer > 0) {
			warning_x = 744;
			warning_x2 = noone;
			warning_timer--;
		}
		else if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_LEFT, 2, 25);
		}
	break;	
	
	case (6):
		if (warning_timer > 0) {
			warning_x = 1176;
			warning_x2 = noone;
			warning_timer--;
		}
		else if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_RIGHT, 2, 27);
		}
	break;	
	
	case (7):
		if (warning_timer > 0) {
			warning_x = 744;
			warning_x2 = noone;
			warning_timer--;
		}
		else if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_LEFT, 2, 28);
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_CENTER, 2, 22);
		}
	break;	

	case (8):
		if (warning_timer > 0) {
			warning_x = 1176;
			warning_x2 = noone;
			warning_timer--;
		}
		else if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_LEFT, 2, 20);
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_RIGHT, 2, 24);
		}
	break;	
	
	case (9):
		if (warning_timer > 0) {
			warning_x = 744;
			warning_x2 = 1176;
			warning_timer--;
		}
		else if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_LEFT, 2, 25);
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_CENTER, 2, 20);
			scr_create_enemy_tracer(TRACER_MOVE.FROM_BOTTOM_RIGHT, 2, 25);
		}
	break;	
	
	case (10):
		warning_x = noone;
		warning_x2 = noone;
		warning_timer = noone;
		if (tracer_spawn_timer>0 && tracer_spawn_timer%5==0) {
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_LEFT, 1);
			scr_create_enemy_tracer(TRACER_MOVE.FROM_TOP_RIGHT, 1);
		}
		
		if (triond_spawned && !instance_exists(obj_controller_trio_nd)) {
			tracer_phase++;
		}
		
		if (!triond_spawned) {
			scr_scr_create_trio_nd();
			triond_spawned=true;
		}
	break;
		
	case (11):
		instance_destroy();
	break;
}

if (warning_timer <= 0 || warning_timer == noone) {
	tracer_spawn_timer--;
}

// After timer is finished if-else block increments phase, resets timer.
if (tracer_phase < 10 && tracer_spawn_timer <=-60) {
	tracer_phase++;
	tracer_spawn_timer=120;
	warning_timer = 60;
}
else if (tracer_phase >= 10 && tracer_spawn_timer <= 0) {
	tracer_spawn_timer=120;
}

show_debug_message("Tracer Phase: "+string(tracer_phase));
show_debug_message("Tracer Spawn Timer: "+string(tracer_spawn_timer));