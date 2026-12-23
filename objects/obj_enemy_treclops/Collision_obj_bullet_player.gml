instance_destroy(other);

var sound=choose(snd_explosion_normal, snd_explosion_high, snd_explosion_low, snd_explosion_lower);
audio_play_sound(sound, 1, false);

if (global.tre_phase == TRECLOPS_PHASE.ONE || global.tre_phase == TRECLOPS_PHASE.TWO || global.tre_phase == TRECLOPS_PHASE.FIVE) enemy_health--;
if (global.tre_phase == TRECLOPS_PHASE.FIVE && enemy_health<=0) {
	
	obj_points.points += 1000;
	obj_points.achieve_one = true;
	obj_points.enemies_killed += 1;
	
	scr_game_end();
	
	instance_destroy();
	
}