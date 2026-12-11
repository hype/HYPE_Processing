import hype.*;
import hype.extended.behavior.HOrbiter3D;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect      d1;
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

	d1 = new HRect(70);
	d1.rounding(6).noStroke().fill(#FF3300).anchorAt(H.CENTER).rotation(45);

	orb = new HOrbiter3D(w, h, 0).zSpeed(1.5).ySpeed(0.2).radius(350);
}

void draw() {
	background(clrBg);

	orb.run();
	d1.loc( orb.x(), orb.y(), orb.z() ).draw(this.g);

	//simple sphere mesh to show orbit range
	push();
		translate(w, h, 0);
		stroke(#666666);
		noFill();
		sphereDetail(20);
		sphere(280);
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
