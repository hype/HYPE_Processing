import hype.*;
import hype.extended.behavior.HOrbiter3D;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 42;
HRect[]      d = new HRect[numAssets];
HOrbiter3D[] orb = new HOrbiter3D[numAssets];
HColorPool   colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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
		d[i].rounding(14).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).rotation(45);

		orb[i] = new HOrbiter3D(w, h, 0).zSpeed( random(-1.5, 1.5) ).ySpeed( random(-0.5, 0.5) ).radius(350).zAngle( (int)random(360) ).yAngle( (int)random(360) );
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		orb[i].run();
		d[i].loc( orb[i].x(), orb[i].y(), orb[i].z() ).draw(this.g);
	}

	//simple sphere mesh to show orbit range
	push();
		translate(w, h, 0);
		stroke(#4D4D4D);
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
