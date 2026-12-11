import hype.*;
import hype.extended.behavior.HTimer;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 100;
int        numActive = 0;
HRect[]    d = new HRect[numAssets];
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HTimer     timer = new HTimer().interval(100).numCycles(numAssets);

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

	hint(DISABLE_OPTIMIZED_STROKE);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(14).strokeWeight(6).stroke(#000000, 75).fill( colors.getColor() ).loc( (int)random(stageW), (int)random(stageH) ).rotation(45).size( 70+((int)random(3)*70) ).anchorAt(H.CENTER);
	}
}

void draw() {
	background(clrBg);

	timer.run();
	if (timer.fired()) ++numActive;

	for (int i = 0; i < numActive; ++i) {
		d[i].draw(this.g);
	}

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
