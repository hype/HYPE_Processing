import hype.*;
import hype.extended.behavior.HFollow;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect   d1;
HFollow follow;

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
	d1.rounding(56).noStroke().fill(#ECECEC).loc(w, h).anchorAt(H.CENTER).rotation(45);

	// Note: for HFollow we have the following constructors:
	// - new HFollow()
	// - new HFollow(float ease)
	// - new HFollow(float ease, float spring)
	// - new HFollow(float ease, float spring, HLocatable goal)

	follow = new HFollow().loc(w, h);
}

void draw() {
	background(clrBg);

	follow.run();
	d1.loc( follow.x(), follow.y() );
	d1.draw(this.g);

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
