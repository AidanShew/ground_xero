depth = 0;

enum DISPLAY {
	MAIN_OPTIONS,
	CONTROLS,
	HELP,
	TRANS
}

pu_speed = 15;

buttons = [];

button_pad = 25;

next_state = DISPLAY.MAIN_OPTIONS
state = DISPLAY.TRANS;
