import hype.*;
import hype.extended.behavior.HRandomTrigger;
import hype.extended.behavior.HTimer;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #000000;

// **************************************************

int            numAssets = 150;
HRect[]        d = new HRect[numAssets];
float[]        dSize = new float[numAssets];
int[]          dState = new int[numAssets];
HTween[]       tS = new HTween[numAssets];
HTween[]       tR = new HTween[numAssets];
HTween[]       tA = new HTween[numAssets];
HTimer[]       timer = new HTimer[numAssets];
HColorPool     colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HRandomTrigger trigger = new HRandomTrigger(1f/6);
HCanvas        canvas;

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

	canvas = new HCanvas(P3D).autoClear(false).fade(1).background(clrBg, 0).clearDepth(true);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(14).strokeWeight(1).fill(#000000, 25).anchorAt(H.CENTER);

		tS[i] = new HTween();
		tR[i] = new HTween();
		tA[i] = new HTween();
		timer[i] = new HTimer().interval(250);
	}
}

void draw() {
	background(clrBg);

	trigger.run();
	if (trigger.fired()) appear();

	for (int i = 0; i < numAssets; ++i) {
		if (dState[i] == 0) continue;

		if (!tS[i].isDone()) tS[i].run();
		if (!tR[i].isDone()) tR[i].run();
		if (!tA[i].isDone()) tA[i].run();

		if (dState[i] == 1) {
			// tween has appeared / start timer
			if (tA[i].isDone()) {
				timer[i].reset();
				dState[i] = 2;
			}
		} else if (dState[i] == 2) {
			timer[i].run();

			// timer starts / holds art on screen for 250 miliseconds / then tweens it away
			if (timer[i].fired()) {
				tS[i].start(1).end(2).ease(0.01).spring(0.99).reset();
				tR[i].start(90).end(-90).ease(0.01).spring(0.7).reset();
				tA[i].start(255).end(0).ease(0.01).spring(0.95).reset();
				dState[i] = 3;
			}
		} else if (dState[i] == 3) {
			// on screen pause is finished lets remove
			if (tA[i].isDone()) {
				canvas.remove(d[i]);
				dState[i] = 0;
				continue;
			}
		}

		d[i].size( dSize[i] * tS[i].cur() ).anchorAt(H.CENTER).rotation( tR[i].cur() ).alpha( round(tA[i].cur()) );
	}

	canvas.draw(this.g);

	visualizeHelper();
}

// **************************************************

void appear() {
	for (int i = 0; i < numAssets; ++i) {
		if (dState[i] == 0) {
			dSize[i] = 35 + ((int)random(5)*35);
			d[i].stroke( colors.getColor() ).loc( (int)random(stageW), (int)random(stageH) ).size(0).rotation(-90).alpha(0);
			canvas.add(d[i]);

			tS[i].start(0).end(1).ease(0.03).spring(0.95).reset();
			tR[i].start(-90).end(90).ease(0.01).spring(0.7).reset();
			tA[i].start(0).end(255).ease(0.1).spring(0.95).reset();

			dState[i] = 1;
			return;
		}
	}
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	// strokeWeight(1);
	// stroke(#666666);
	// noFill();
	// line(0, h, stageW, h);
	// line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
