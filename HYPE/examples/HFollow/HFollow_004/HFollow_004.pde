import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect      d1;
HFollow    follow;
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

	hint(DISABLE_DEPTH_TEST);

	d1 = new HRect(140);
	d1.rounding(56).strokeWeight(2).fill(#111111).loc(w, h).anchorAt(H.CENTER).rotation(45);

	follow = new HFollow().loc(w, h).ease(0.05).spring(0.95);
}

void draw() {
	follow.run();
	d1.loc( follow.x(), follow.y() );
	d1.stroke( colors.getColor() );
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
