/*
GameMaker automatically deletes Homing Timer array when this object is deleted (Garbage Collection).
If the array is empty, then that MUST mean that the player collected all of it's bullets. Combo is incremented.
If the array is not empty, but it is outside of the room, then it is deleted, it's objects are deleted respectively.
*/

homing_timer -= 1;
	
var bullets_exist = false;

for (var i = 0; i < array_length(bullet_collect); i++) {
	if (instance_exists(bullet_collect[i])) bullets_exist = true;
}

if (!bullets_exist && ( array_length(bullet_collect) != 0) ) {
	if (instance_exists(obj_player)) {
		obj_points.combo = 0;
		obj_points.chain = 0;
	}
	instance_destroy(self);
}

if (array_length(bullet_collect) == 0) {
	obj_points.combo += 1;
	instance_destroy(self);
}