import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.behavior.HRotate;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect   d1, d2;
HRotate r1 = new HRotate().speedZ(1.0);
HFollow follow;
PVector v1 = new PVector(); // where the bounds start (x,y)
PVector v2 = new PVector(); // the size of the bounds (width, height)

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
	d1.rounding(14).noStroke().fill(#0095A8).anchorAt(H.CENTER).loc(w, h);

	// an outline that is resized every frame to fit around d1

	d2 = new HRect();
	d2.rounding(14).strokeWeight(2).stroke(#FF3300).noFill();

	// follows the mouse / starts at the center of the stage

	follow = new HFollow().loc(w, h);
}

void draw() {
	background(clrBg);

	follow.run();
	r1.run();

	d1.rotation( r1.cur() ).loc( follow.x(), follow.y() );

	// bounds() fills the two PVectors with the upright box that d1 fits inside, however it is turned

	d1.bounds(v1, v2);
	d2.size(v2.x, v2.y).loc(v1.x, v1.y);

	d1.draw(this.g);
	d2.draw(this.g);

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
