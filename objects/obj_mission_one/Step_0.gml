switch (section) {
	case (1):
		spr_create_swoop(false);
		if (swoop_spawn_timer<=-30) {
			swoop_spawn_timer = 90;
			section++;
		}
	break;
	
	case (2):
		spr_create_swoop(true);
		if (swoop_spawn_timer<=-30) section++;
	break;
	
	case (3):
		scr_create_helix();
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
	
	case (4):
		if (!trio_spawned) {
			scr_create_trio();
			trio_spawned=true;
		}
		else if (!instance_exists(obj_controller_trio)) section++;
	break;
	
	case (5):
		scr_create_pack(false);
		if (pack_iteration>=4) {
			pack_spawn_timer = 120;
			pack_iteration = 0;
			spawn_pack=true;
			
			section++;
		}
	break;
	
	case (6):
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
	
	case (7):
		scr_create_circuit();
		if (circuit_spawn_timer<=-400) section++;
	break;
	
	case (8):
		if (!single_spiral_spawned) {
			scr_create_single_spiral();
			single_spiral_spawned = true;
		}
		else if (!instance_exists(obj_enemy_drone)) section++;
		single_spiral_timer--;
	break;
	
	case (9):
	
		if (!revolver_spawned) {
			scr_create_revolver();
			revolver_spawned=true;
		}
		
		// Section will progress if retreat_timer is less than -180 or both controllers are destroyed
		else if (--retreat_timer <= -180 || 
		(revolver_spawned && !instance_exists(obj_controller_revolver_left) && 
		!instance_exists(obj_controller_revolver_right))) section++;
		
	break;
	
	case (10):
		scr_create_pack(true);
		if (pack_iteration>=4) {
			section++;
		}
	break;
	
	case (11):
		if (!tracer_spawned) {
			scr_create_tracer_section();
			tracer_spawned=true;
		}
		else if (tracer_spawned && !instance_exists(obj_controller_tracer)) {
			section++;
		}
	break;
	
	case (12):
		if (timer_tre_delay > 0) timer_tre_delay--;
		else if (!ind_start_tre) { 
			ind_start_tre = true;
			scr_tre_intro();
		}
		
		if (treclops_spawned && !instance_exists(obj_enemy_treclops)) {
			section++;
		}
	break;
	
	case (13):
		instance_destroy(self);
	break;
}