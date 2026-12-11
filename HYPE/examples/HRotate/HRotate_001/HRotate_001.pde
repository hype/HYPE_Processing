import hype.*;
import hype.extended.behavior.HRotate;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect   d1, d2, d3;
HRotate r1, r2, r3;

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

	d1 = new HRect(140);
	d1.rounding(14).anchorAt(H.CENTER).loc(175, h).noStroke().fill(#FF9900);

	d2 = new HRect(140);
	d2.rounding(14).anchorAt(H.CENTER).loc(w, h).noStroke().fill(#FF6600);

	d3 = new HRect(140);
	d3.rounding(14).anchorAt(H.CENTER).loc(stageW - 175, h).noStroke().fill(#FF3300);

	// This sets r1 to rotate 2 degrees every time r1.run() is called

	r1 = new HRotate();
	r1.speedZ(2);

	// There is also a radians version of the speedZ() method:

	r2 = new HRotate();
	r2.speedZRad(TWO_PI/90);

	// Alternatively, you can use HRotate this way: (speed)

	r3 = new HRotate(-0.5);
}

void draw() {
	background(clrBg);

	r1.run();
	d1.rotation( r1.cur() ).draw(this.g);

	r2.run();
	d2.rotation( r2.cur() ).draw(this.g);

	r3.run();
	d3.rotation( r3.cur() ).draw(this.g);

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
