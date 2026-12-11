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
	d1.rounding(56).strokeWeight(2).stroke(0, 150).loc(w, h).anchorAt(H.CENTER).rotation(45);

	follow = new HFollow().loc(w, h).ease(0.01).spring(0.95).goal( new HVector(140, 140, 0) );
}

void draw() {
	// background(clrBg);

	follow.run();
	d1.loc( follow.x(), follow.y(), follow.z() );
	d1.draw(this.g);

	if (frameCount % 20 == 0) follow.goal( new HVector( (int)random(stageW), (int)random(stageH), (int)random(-700, 280) ) );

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
