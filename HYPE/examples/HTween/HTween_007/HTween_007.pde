import hype.*;
import hype.extended.behavior.HRandomTrigger;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int            numAssets = 25;
int            numActive = 0;
int            next = 0;
HRect[]        d = new HRect[numAssets];
HTween[]       t = new HTween[numAssets];
HColorPool     colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HRandomTrigger trigger = new HRandomTrigger(1f/15);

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

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(14).noStroke().anchorAt(H.CENTER).rotation(45);

		t[i] = new HTween().ease(0.01).spring(0.9);
	}
}

void draw() {
	background(clrBg);

	trigger.run();

	if (trigger.fired()) {
		d[next].size( 35 + ((int)random(5)*35) ).anchorAt(H.CENTER).fill( colors.getColor() ).loc(w, h);
		t[next].start(w, h).end( (int)random(stageW), (int)random(stageH) ).reset();

		next = (next + 1) % numAssets;
		if (numActive < numAssets) ++numActive;
	}

	for (int i = 0; i < numActive; ++i) {
		if (!t[i].isDone()) t[i].run();
		d[i].loc( t[i].cur1(), t[i].cur2() ).draw(this.g);
	}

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
