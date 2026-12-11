import hype.*;
import hype.extended.behavior.HRotate;

int     stageW = 900;
int     stageH = 900;
int     w, h, m;
color   clrBg  = #242424;

// **************************************************

HRect   d1;
HRotate r1;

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
	m = 225;

	r1 = new HRotate().speedX(0.4).speedY(0.6).speedZ(0.8);
	d1 = new HRect(300);
	d1.rounding(20).noStroke().fill(#FF3300).anchorAt(H.CENTER).loc(w, h);
}

void draw() {
	background(clrBg);

	// one HRotate turns on all three axes / read each axis with curX(), curY(), curZ()

	r1.run();
	d1.rotationX( r1.curX() ).rotationY( r1.curY() ).rotationZ( r1.curZ() ).draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the x,y anchor point of the object

	strokeWeight(2);
	stroke(#0095a8);
	fill(#333333);

	ellipse(d1.x(), d1.y(), 6, 6);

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
