import hype.*;
import hype.extended.behavior.HRandomTrigger;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect          d1;
HRandomTrigger trigger;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;

	/*
	* Create a new randomTrigger with a 1 in 15 chance
	* of triggering everytime trigger.run() is called.
	*/

	trigger = new HRandomTrigger( 1f/15 );
	// trigger = new HRandomTrigger().chance( 1f/15 ); // same as above

	d1 = new HRect();
	d1.rounding(11).strokeWeight(2).stroke(#999999).fill(#202020).loc(w, h).size( 70+((int)random(3)*70) ).anchorAt(H.CENTER);
}

void draw() {
	background(clrBg);

	// Asking if it fired is similar to HTimer / run() first, then fired()

	trigger.run();

	if (trigger.fired()) {
		d1.loc( random(70, stageW-70), random(70, stageH-70) ).size( 70+((int)random(3)*70) ).anchorAt(H.CENTER).rotationRad( random(TWO_PI) );
	}

	d1.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
