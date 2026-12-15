obj_player_controls.fireismouse = obj_file.player_data.fireismouse;
obj_player_controls.switchismouse = obj_file.player_data.switchismouse;
obj_player_controls.leftismouse = false;
obj_player_controls.rightismouse = false;
obj_player_controls.upismouse = false;
obj_player_controls.downismouse = false;


ctrl_left = keyboard_check(ord("A"));
ctrl_right = keyboard_check(ord("D"));
ctrl_up = keyboard_check(ord("W"));
ctrl_down = keyboard_check(ord("S"));
ctrl_fire = obj_file.player_data.ctrl_fire;
ctrl_switch = obj_file.player_data.ctrl_switch;