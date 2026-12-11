import hype.*;
import hype.extended.behavior.HTween;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// DRAWABLES

HRect d1, d2, d3;
int startY = 200;
int endY = stageH-startY;

// **************************************************

// TWEENS

HTween t1, t2, t3;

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

	d1 = new HRect(100);
	d1.rounding(10).noStroke().fill(#FF9900).loc(w/2, startY).anchorAt(H.CENTER);
	t1 = new HTween().start(d1.x(), d1.y()).end(d1.x(), endY).ease(0.003).spring(0.95);

	d2 = new HRect(100);
	d2.rounding(10).noStroke().fill(#FF6600).loc(w, startY).anchorAt(H.CENTER);
	t2 = new HTween().start(d2.x(), d2.y()).end(d2.x(), endY).ease(0.004).spring(0.95);

	d3 = new HRect(100);
	d3.rounding(10).noStroke().fill(#FF3300).loc(w+(w/2), startY).anchorAt(H.CENTER);
	t3 = new HTween().start(d3.x(), d3.y()).end(d3.x(), endY).ease(0.005).spring(0.95);
}

void draw() {
	background(clrBg);

	if (!t1.isDone()) t1.run();
	if (!t2.isDone()) t2.run();
	if (!t3.isDone()) t3.run();

	d1.y(t1.cur2()).draw(this.g);
	d2.y(t2.cur2()).draw(this.g);
	d3.y(t3.cur2()).draw(this.g);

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
