import hype.*;
import hype.extended.behavior.HRotate;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

HShape  d1, d2;
HRotate r1, r2;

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

	d1 = new HShape(pathToData + "cog_sm.svg");
	d1.enableStyle(false).scale(1.4).fill(#FF3300).anchorAt(H.CENTER).loc(312, 578);
	r1 = new HRotate(-0.5);

	d2 = new HShape(pathToData + "cog_lg.svg");
	d2.enableStyle(false).scale(1.4).fill(#FF6600).anchorAt(H.CENTER).loc(966, 364);
	r2 = new HRotate(0.3333);
}

void draw() {
	background(clrBg);

	r1.run();
	d1.rotation( r1.cur() ).draw(this.g);

	r2.run();
	d2.rotation( r2.cur() ).draw(this.g);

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
