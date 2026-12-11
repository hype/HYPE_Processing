import hype.*;
import hype.extended.behavior.HRandomTrigger;
import hype.extended.behavior.HTimer;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int            numAssets = 250;
HRect[]        d = new HRect[numAssets];
float[]        dSize = new float[numAssets];
int[]          dState = new int[numAssets];
HTween[]       t = new HTween[numAssets];
HTimer[]       timer = new HTimer[numAssets];
HColorPool     colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HRandomTrigger trigger = new HRandomTrigger(5f/15);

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

		t[i] = new HTween();
		timer[i] = new HTimer().interval(3000);
	}
}

void draw() {
	background(clrBg);

	trigger.run();
	if (trigger.fired()) appear();

	for (int i = 0; i < numAssets; ++i) {
		if (dState[i] == 0) continue;

		if (dState[i] == 1) {
			t[i].run();

			// tween has appeared / start timer
			if (t[i].isDone()) {
				timer[i].reset();
				dState[i] = 2;
			}
		} else if (dState[i] == 2) {
			timer[i].run();

			// timer starts / holds art on screen for 3 seconds / then tweens it away
			if (timer[i].fired()) {
				t[i].start(1).end(0).ease(0.1).spring(0.7).reset();
				dState[i] = 3;
			}
		} else if (dState[i] == 3) {
			t[i].run();

			// on screen pause is finished lets remove
			if (t[i].isDone()) {
				dState[i] = 0;
				continue;
			}
		}

		d[i].size( dSize[i] * t[i].cur() ).anchorAt(H.CENTER).draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void appear() {
	for (int i = 0; i < numAssets; ++i) {
		if (dState[i] == 0) {
			dSize[i] = 35 * HMath.randomInt(1, 6);
			d[i].fill( colors.getColor() ).loc( HMath.randomInt(stageW), HMath.randomInt(stageH) );

			// set initial HRect scale to 0
			t[i].start(0).end(1).ease(0.03).spring(0.95).reset();

			dState[i] = 1;
			return;
		}
	}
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
