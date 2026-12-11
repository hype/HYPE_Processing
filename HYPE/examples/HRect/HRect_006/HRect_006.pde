import hype.*;
import hype.extended.behavior.HRotate;

int     stageW = 900;
int     stageH = 900;
int     w, h, m;
color   clrBg  = #242424;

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
	m = stageW/4;

	r1 = new HRotate().speedZ(1.0);
	d1 = new HRect(100);
	d1.rounding(5).noStroke().fill(#FF3300).loc(w-m, h);

	r2 = new HRotate().speedZ(1.0);
	d2 = new HRect(100);
	d2.rounding(5).noStroke().fill(#FF6600).anchorAt(H.CENTER).loc(w, h);

	r3 = new HRotate().speedZ(1.0);
	d3 = new HRect(100);
	d3.rounding(5).noStroke().fill(#FF9900).anchor(50, 25).loc(w+m, h); // anchor(x, y) / move the anchor points to a specific location
}

void draw() {
	background(clrBg);

	// every rect turns around its own anchor point / top left, center, and (50, 25)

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

	// visualize the x,y anchor point of the object

	strokeWeight(2);
	stroke(#0095a8);
	fill(#333333);

	ellipse(d1.x(), d1.y(), 6, 6);
	ellipse(d2.x(), d2.y(), 6, 6);
	ellipse(d3.x(), d3.y(), 6, 6);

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
