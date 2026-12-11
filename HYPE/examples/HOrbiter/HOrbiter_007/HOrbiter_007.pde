import hype.*;
import hype.extended.behavior.HOrbiter;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numArms = 3;                         // an orbit, on an orbit, on an orbit
HOrbiter[] orb = new HOrbiter[numArms];
float[]    armRadius = {220, 120, 60};
float[]    armSpeed = {0.3, -0.93, 2.19};

HEllipse   d1;                                  // the pen / it sits at the end of the last arm
HCanvas    canvas;                              // keeps everything the pen has drawn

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

	for (int i = 0; i < numArms; ++i) {
		orb[i] = new HOrbiter(w, h).radius( armRadius[i] ).speed( armSpeed[i] );

		if (i > 0) orb[i].parent( orb[i-1] );   // each arm circles the end of the arm before it
	}

	d1 = new HEllipse(3);
	d1.noStroke().fill(#ECECEC).anchorAt(H.CENTER);

	canvas = new HCanvas(P3D).autoClear(false); // autoClear(false) = never wipe the canvas, so the pen leaves a line
	canvas.add(d1);
}

void draw() {
	background(clrBg);

	orb[numArms-1].run();                       // running the last arm runs the whole chain / each arm runs its parent first
	d1.loc( orb[numArms-1].x(), orb[numArms-1].y() );

	canvas.draw(this.g);

	// the arms / from the center to the end of the first arm, from there to the end of the second, and so on

	strokeWeight(1);
	stroke(#666666);
	noFill();

	float fromX = w;
	float fromY = h;

	for (int i = 0; i < numArms; ++i) {
		line(fromX, fromY, orb[i].x(), orb[i].y());
		ellipse(fromX, fromY, armRadius[i] * 2, armRadius[i] * 2);

		fromX = orb[i].x();
		fromY = orb[i].y();
	}

	visualizeHelper();
}

// **************************************************

void keyPressed() {
	// spacebar = new speeds for the three arms, and a clean canvas

	if (key == ' ') {
		for (int i = 0; i < numArms; ++i) {
			armSpeed[i] = random(-2.5, 2.5) / (numArms - i);
			orb[i].speed( armSpeed[i] );
		}

		canvas.graphics().beginDraw();
		canvas.graphics().clear();
		canvas.graphics().endDraw();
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
