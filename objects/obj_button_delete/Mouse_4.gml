// Inherit the parent event
event_inherited();

if (file_exists("player_profile.json")) file_delete("player_profile.json");
game_end(); //Ends the game on click.