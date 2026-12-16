depth = 0;

x1 = room_width * 0.5;
y1 = room_height * 0.8;
x2 = room_width * 0.5;
y2 = room_height * 0.9;

enum DISPLAY {
	MAIN_OPTIONS,
	CONTROLS,
	HELP,
	DEATH,
	PAUSE,
	OPTIONS,
	CAREER,
	GUILTS,
	DESTROY,
	TRANS
}

buttons = [];

button_pad = 25;

next_state = noone;
state = DISPLAY.TRANS;
