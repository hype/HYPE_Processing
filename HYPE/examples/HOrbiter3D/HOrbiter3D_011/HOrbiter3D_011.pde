import hype.*;
import hype.extended.behavior.HOrbiter3D;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HBox       d1;
HOrbiter3D orb;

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

	d1 = new HBox();
	d1.depth(25).width(5).height(5).noStroke().fill(#FF3300);

	orb = new HOrbiter3D(w, h, 0).zSpeed(1.5).ySpeed(0.2).radius(350);
}

void draw() {
	background(clrBg);

	orb.run();
	PVector pt = orb.getNextPoint();

	//simple sphere mesh to show orbit range
	push();
		translate(w, h, 0);
		stroke(#666666);
		noFill();
		sphereDetail(20);
		sphere(280);
	pop();

	//point a box from current orbit point towards next orbit point
	PVector dir = new PVector(pt.x - orb.x(), pt.y - orb.y(), pt.z - orb.z());
	dir.normalize();

	lights();
	d1.loc( orb.x(), orb.y(), orb.z() ).rotationXRad( atan2(-dir.y, dir.z) ).rotationYRad( asin(dir.x) ).draw(this.g);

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
