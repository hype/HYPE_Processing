import hype.*;
import hype.extended.behavior.HTimer;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 4;
int        numActive = 0;
HRect[]    d = new HRect[numAssets];
HTween[]   t = new HTween[numAssets];
HColorPool colors = new HColorPool(#FFFFFF, #666666, #0095A8, #FF3300);
HTimer     timer = new HTimer().interval(200);
HCanvas    canvas;

int        yPosTop = 140;
int        yPosBot = stageH - 140;

boolean[]  goingDown = new boolean[numAssets];
int        animDelayInit = 50;
int[]      animDelay = new int[numAssets];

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

	canvas = new HCanvas(P3D).autoClear(false).fade(5).background(clrBg, 0);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect(140);
		d[i].rounding(14).noStroke().fill( colors.getColorAt(i) ).loc( 133 + (i * 210), yPosTop ).rotation(45).anchorAt(H.CENTER);

		// tween down

		t[i] = new HTween().start( d[i].x(), yPosTop ).end( d[i].x(), yPosBot ).ease(0.01).spring(0.9);

		goingDown[i] = true;
		animDelay[i] = animDelayInit;
	}
}

void draw() {
	background(clrBg);

	timer.run();

	if (timer.fired() && numActive < numAssets) {
		canvas.add( d[numActive] );
		++numActive;
	}

	for (int i = 0; i < numActive; ++i) {
		if (!t[i].isDone()) {
			t[i].run();
			d[i].loc( t[i].cur1(), t[i].cur2() );
		} else {
			// the tween has reached its end destination / wait, then animate the other direction

			--animDelay[i];

			if (animDelay[i] <= 0) {
				goingDown[i] = !goingDown[i];

				// tween down
				if (goingDown[i]) t[i].start( d[i].x(), yPosTop ).end( d[i].x(), yPosBot ).reset();
				// tween up
				else              t[i].start( d[i].x(), yPosBot ).end( d[i].x(), yPosTop ).reset();

				animDelay[i] = animDelayInit;
			}
		}
	}

	canvas.draw(this.g);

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
