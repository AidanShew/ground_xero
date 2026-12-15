gpu_set_texfilter(false);

if (!instance_exists(obj_controls)) { instance_create_layer(0,0,"Instances", obj_pop_up); }

if (!instance_exists(obj_game)) { instance_create_layer(0,0,"Instances", obj_game); }

if (!instance_exists(obj_scrolling_text)) { instance_create_layer(0,0,"Instances", obj_scrolling_text); }

if (!instance_exists(obj_pause_manager)) { instance_create_layer(0,0,"Instances", obj_pause_manager);  }
	
if (!instance_exists(obj_ratio)) { instance_create_layer(0,0,"Instances", obj_ratio); }

if (!instance_exists(obj_controls)) { instance_create_layer(0,0,"Instances", obj_controls); }

// File must be created first so player controls can reference the saved file.
//	- Same for points.
if (!instance_exists(obj_file)) { instance_create_layer(0,0,"Instances", obj_file); }

if (!instance_exists(obj_player_controls)) { instance_create_layer(0,0,"Instances", obj_player_controls); }

if (!instance_exists(obj_points)) { instance_create_layer(0,0,"Instances", obj_points); }