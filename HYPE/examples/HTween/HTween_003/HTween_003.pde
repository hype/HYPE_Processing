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

HTween t1a;
HTween t2a, t2b;
HTween t3a, t3b, t3c, t3d;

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

	// nothing clears the stage in draw() / this keeps every new rect on top of the ones before it, stroke and fill

	hint(DISABLE_DEPTH_TEST);

	d1 = new HRect(100);
	d1.rounding(10).stroke(#000000, 100).fill(#FF9900).loc(w/2, startY).anchorAt(H.CENTER).rotation(45);
	t1a = new HTween().start(d1.x(), d1.y()).end(d1.x(), endY).ease(0.005).spring(0.95);

	d2 = new HRect(0);
	d2.rounding(10).stroke(#000000, 100).fill(#FF6600).loc(w, startY).anchorAt(H.CENTER).rotation(45);
	t2a = new HTween().start(d2.x(), d2.y()).end(d2.x(), endY).ease(0.005).spring(0.95);
	t2b = new HTween().start(0).end(100).ease(0.005).spring(0.95);

	d3 = new HRect(0);
	d3.rounding(10).stroke(#000000, 100).fill(#FF3300).loc(w+(w/2), startY).anchorAt(H.CENTER).rotation(45);
	t3a = new HTween().start(d3.x(), d3.y()).end(d3.x(), endY).ease(0.005).spring(0.95);
	t3b = new HTween().start(0).end(100).ease(0.005).spring(0.95);
	t3c = new HTween().start(0).end(255).ease(0.005).spring(0.95);
	t3d = new HTween().start(-45).end(400).ease(0.005).spring(0.95);
}

void draw() {
	// no background(clrBg) here / every frame is painted on top of the last one, so the rects leave a trail

	if (!t1a.isDone()) t1a.run();
	d1.y(t1a.cur2()).draw(this.g);

	if (!t2a.isDone()) t2a.run();
	if (!t2b.isDone()) t2b.run();
	d2.y(t2a.cur2()).size(t2b.cur()).draw(this.g);

	if (!t3a.isDone()) t3a.run();
	if (!t3b.isDone()) t3b.run();
	if (!t3c.isDone()) t3c.run();
	if (!t3d.isDone()) t3d.run();
	d3.y(t3a.cur2()).size(t3b.cur()).alpha( (int)t3c.cur() ).rotation(t3d.cur()).draw(this.g);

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
