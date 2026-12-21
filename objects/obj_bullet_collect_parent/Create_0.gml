red = noone;
depth = -101;
homing_timer = 20;

bullet_collect = [];

for (var i = 0; i < 6; i++) {
	var bx;
	var by;
	
	if (i < 3) {
		bx = x + (i * 20);
		by = y;
	}
	else {
		bx = x + ((i-3) * 20);
		by = (y + 35);
	}
	
	var bullet = instance_create_layer(bx, by, "Instances", obj_bullet_collect);
	bullet.parent = id;
	
	bullet_collect[i] = bullet;
}