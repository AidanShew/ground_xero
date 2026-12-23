instance_destroy(other);

enemy_health-=other.damage;
	
//Plays sound effect
var sound=choose(snd_explosion_normal, snd_explosion_high, snd_explosion_low, snd_explosion_lower);
audio_play_sound(sound, 1, false);

if (enemy_health <= 0) {
	obj_points.points += 10;
	obj_points.enemies_killed += 1;
	
	instance_destroy(self);
}