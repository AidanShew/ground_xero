switch (section) {
	case (1):
		create_swoop();
		if (swoop_spawn_timer<=-30) section++;
	break;
	
	case (2):
		create_helix();
		if (helix_spawn_timer<=-180) {
			if (obj_bg_water.state == WATER.FULL_SCREEN) {
				obj_bg_water.state = WATER.TRANSITION;
				obj_bg_cloud_bg.state = CLOUD.TRANSITION;
				obj_bg_cloud_fg.state = CLOUD.TRANSITION;
			}
			
			if (obj_bg_cloud_bg.state == CLOUD.MOVE_DOWN &&
				obj_bg_cloud_fg.state == CLOUD.MOVE_DOWN && 
				obj_bg_water.state == WATER.MOVE_DOWN)  {
				instance_create_layer(x,y,"Instances", obj_bg_moon); // Create moon for background.
				section++;
			}
		}
	break;
	
	case (3):
		if (!trio_spawned) {
			scr_create_trio();
			trio_spawned=true;
		}
		else if (!instance_exists(obj_controller_trio)) section++;
		
		show_debug_message("Trio Controller?: "+string(instance_exists(obj_controller_trio)));
	break;
	
	case (4):
		create_cross();
		if (cross_spawn_timer <= -180) {
			if (obj_bg_cloud_bg.state == CLOUD.MOVE_DOWN) {
				if (instance_exists(obj_bg_water)) obj_bg_water.state = WATER.TO_SKY;
				obj_bg_cloud_bg.state = CLOUD.TO_SKY;
				obj_bg_cloud_fg.state = CLOUD.TO_SKY;
			}
			
			if (obj_bg_cloud_bg.state == CLOUD.SKY_ZONE &&
				obj_bg_cloud_fg.state == CLOUD.SKY_ZONE)  {
				section++;
			}
		}
	break;
	
	case (5):
		scr_create_circuit();
		if (circuit_spawn_timer<=-400) section++;
	break;
	
	case (6):
		if (!single_spiral_spawned) {
			scr_create_single_spiral();
			single_spiral_spawned = true;
		}
		else if (!instance_exists(obj_enemy_drone)) section++;
		single_spiral_timer--;
	break;
	
	case (7):
	
		if (!revolver_spawned) {
			scr_create_revolver();
			revolver_spawned=true;
		}
		// Section will progress if retreat_timer is less than -180 or both controllers are destroyed
		else if (--retreat_timer <= -180 || 
		(revolver_spawned && !instance_exists(obj_controller_revolver_left) && 
		!instance_exists(obj_controller_revolver_right))) section++;
		
	break;
	
	case (8):
		scr_create_pack();
		if (pack_iteration>=4) {
			section++;
		}
	break;
	
	case (9):
		if (!tracer_spawned) {
			scr_create_tracer_section();
			tracer_spawned=true;
		}
		else if (tracer_spawned && !instance_exists(obj_controller_tracer)) {
			section++;
		}
	break;
	
	case (10):
		if (timer_tre_delay > 0) timer_tre_delay--;
		else if (!ind_start_tre) { 
			ind_start_tre = true;
			scr_tre_intro();
		}
		
		if (treclops_spawned && !instance_exists(obj_enemy_treclops)) {
			section++;
		}
	break;
	
	case (11):
		instance_destroy(self);
	break;
}