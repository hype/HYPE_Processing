/*
	Press spacebar while running the sketch to randomize the pool and orbit
*/
import hype.*;
import hype.extended.behavior.HOrbiter;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 42;
HRect[]    d = new HRect[numAssets];
HOrbiter[] orb = new HOrbiter[numAssets];
HColorPool colors = new HColorPool(#FFFFFF, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HCanvas    canvas;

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

	canvas = new HCanvas(P3D).autoClear(false).fade(5);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect(21, 21);
		d[i].rounding(7).anchorAt(H.CENTER).noStroke().fill( colors.getColor() );
		canvas.add(d[i]);

		float r = floor( random(10, 31) ) * 14;

		orb[i] = new HOrbiter(w, h).speed( random(0.5, 1.5) ).radius(r).startAngle( random(360) );
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		orb[i].run();
		d[i].loc( orb[i].x(), orb[i].y() ).rotation( orb[i].currentAngle() - orb[i].speed() );
	}

	canvas.draw(this.g);

	visualizeHelper();
}

// **************************************************

void keyPressed() {
	if (key == ' ') {
		randomize();
	}
}

void randomize() {
	for (int i = 0; i < numAssets; ++i) {
		d[i].fill( colors.getColor() );

		float r = floor( random(10, 31) ) * 14;

		orb[i].radius(r);
		orb[i].speed( random(0.5, 1.5) );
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
