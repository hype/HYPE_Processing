import hype.*;
import hype.extended.behavior.HOrbiter3D;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect      d1;
HOrbiter3D orb1, orb2;
HCanvas    canvas;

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

	canvas = new HCanvas(P3D).autoClear(false).fade(1).clearDepth(true);

	d1 = new HRect(70);
	d1.rounding(6).noStroke().fill(#FF3300).anchorAt(H.CENTER).rotation(45);
	canvas.add(d1);

	orb1 = new HOrbiter3D(w, h, 0).zSpeed(-1.5).ySpeed(-0.2).radius(280);
	orb2 = new HOrbiter3D(w, h, 0).zSpeed(5).ySpeed(2).radius(105).parent(orb1);
}

void draw() {
	background(clrBg);

	// hint(DISABLE_DEPTH_TEST);

	orb2.run();
	d1.loc( orb2.x(), orb2.y(), orb2.z() );

	canvas.draw(this.g);

	//simple sphere mesh to show orbit range
	push();
		translate(w, h, 0);
		stroke(#333333);
		noFill();
		sphereDetail(20);
		sphere(280);
	pop();

	push();
		translate(orb1.x(), orb1.y(), orb1.z());
		stroke(#4D4D4D);
		noFill();
		sphereDetail(20);
		sphere(105);
	pop();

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
