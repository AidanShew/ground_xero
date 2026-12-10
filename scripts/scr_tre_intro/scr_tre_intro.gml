function scr_tre_intro(parent = obj_mission_one){
	if !(instance_exists(obj_treclops_ani)) {
		instance_create_layer( room_width/2, room_height + 50, "Instances", obj_treclops_ani ) 
		obj_treclops_ani.parent_obj = parent;
	}
}