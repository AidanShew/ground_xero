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
	END,
	PAUSE,
	OPTIONS,
	CAREER,
	GUILTS,
	VERSE,
	DESTROY,
	TRANS
}

enum VERSE {
	ONE = 1,
	TWO,
	THREE
}

verses = [
"This is sample text for verse one of the Book of Guilts, a fictional additional book of the Christian Holy Bible. "+ 
"Verses from the Book of Guilts will help to explain more about this mysterious, dying world."
	];

locked_verses = [
"Unlock by completing Ground Xero",
"Unlock by making it to the Treclops without firing",
"Earn a 50 chain",
"Get an S++ rank"
	];

alpha_box = 0;
alpha_text = 0;

buttons = [];

button_pad = 25;

next_state = noone;
state = DISPLAY.TRANS;
verse_state = noone;

