import hype.*;
import hype.extended.behavior.HOrbiter;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HEllipse   d1;
HOrbiter   orb1, orb2;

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

	d1 = new HEllipse();
	d1.size(3).anchorAt(H.CENTER).fill( #ECECEC ).noStroke();

	orb1 = new HOrbiter(w, h).speed(1).radius(168);
	orb2 = new HOrbiter().speed(-1.6).radius(238).startAngle(-90).parent(orb1);
}

void draw() {
	orb2.run();
	d1.loc( orb2.x(), orb2.y() ).draw(this.g);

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
