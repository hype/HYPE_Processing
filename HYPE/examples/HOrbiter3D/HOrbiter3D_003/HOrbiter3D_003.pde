import hype.*;
import hype.extended.behavior.HOrbiter3D;
import hype.extended.behavior.HTimer;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 42;
int          numActive = 0;
HRect[]      d = new HRect[numAssets];
HOrbiter3D[] orb = new HOrbiter3D[numAssets];
HTimer       timer = new HTimer().interval(75);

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

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect(70);
		d[i].rounding(14).stroke(#000000, 50).fill(#FF3300).anchorAt(H.CENTER).rotation(45).loc(w, h);

		orb[i] = new HOrbiter3D(w, h, 0).zSpeed(1.5).ySpeed(0.2).radius(350);
	}
}

void draw() {
	background(clrBg);

	timer.run();
	if (timer.fired() && numActive < numAssets) ++numActive;

	for (int i = 0; i < numActive; ++i) {
		orb[i].run();
		d[i].loc( orb[i].x(), orb[i].y(), orb[i].z() ).draw(this.g);
	}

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
