import hype.*;
import hype.extended.behavior.HTween;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect d1;         // declare an HRect object

// **************************************************

HTween t1;

int posOffset = 225;
PVector v1 = new PVector(posOffset, posOffset);
PVector v2 = new PVector(stageW-posOffset, posOffset);
PVector v3 = new PVector(stageW-posOffset, stageH-posOffset);
PVector v4 = new PVector(posOffset, stageH-posOffset);

HTween t2;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this); // initialize HYPE library
	background(clrBg);

	w = stageW/2; // move the origin (0,0) to the center of the stage / x
	h = stageH/2; // move the origin (0,0) to the center of the stage / y

	d1 = new HRect(100);
	d1.rounding(10).noStroke().fill(#FF3300).loc(v1.x, v1.y).anchorAt(H.CENTER);

	t1 = new HTween().start(w, h).end(v1.x, v1.y).ease(0.005).spring(0.95);
	t2 = new HTween().ease(0.07).spring(0.7).points(v1, v2, v3, v4);
}

void draw() {
	background(clrBg);

	if (!t1.isDone()) {
		t1.run();
		d1.loc(t1.cur1(), t1.cur2());
	} else {
		t2.run();
		d1.loc(t2.cur1(), t2.cur2());
	}

	d1.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the x,y anchor point of the object

	strokeWeight(2);
	stroke(#0095a8);
	fill(#333333);
	ellipse(w, h, 6, 6);
	ellipse(v1.x, v1.y, 6, 6);
	ellipse(v2.x, v2.y, 6, 6);
	ellipse(v3.x, v3.y, 6, 6);
	ellipse(v4.x, v4.y, 6, 6);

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
