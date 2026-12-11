import hype.*;
import hype.extended.behavior.HOrbiter3D;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HTimer;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 42;
int           numActive = 0;
int           boxSize = 70;
HBox[]        d = new HBox[numAssets];
HOrbiter3D[]  orb = new HOrbiter3D[numAssets];
HOscillator[] oscRZ = new HOscillator[numAssets];
HTimer        timer = new HTimer().interval(70);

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
		d[i] = new HBox();
		d[i].depth(boxSize).width(boxSize).height(boxSize).strokeWeight(2).stroke(#000000, 50).fill(#FF3300).loc(w, h);

		orb[i] = new HOrbiter3D(w, h, 0).zSpeed(1.5).ySpeed(0.2).radius(350);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.4).freq(1).currentStep(i);
	}
}

void draw() {
	background(clrBg);

	pointLight(255, 255, 255, w, h, 392);

	timer.run();
	if (timer.fired() && numActive < numAssets) ++numActive;

	for (int i = 0; i < numActive; ++i) {
		orb[i].run();
		oscRZ[i].run();
		d[i].loc( orb[i].x(), orb[i].y(), orb[i].z() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
	}

	//simple sphere mesh to show orbit range
	push();
		translate(w, h, 0);
		strokeWeight(1);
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
