import hype.*;
import hype.extended.behavior.HNoiseLoop;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 90;
HRect[]      d = new HRect[numAssets];
HNoiseLoop[] noiseLoop = new HNoiseLoop[numAssets];
HGridLayout  layout = new HGridLayout().startLoc(5, stageH/2).spacing(10, 0).cols(numAssets);
HColorPool   colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);
	frameRate(24);            // run the sketch at 24 frames a second

	w = stageW/2;
	h = stageH/2;

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(8);
		d[i].rounding(3).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).loc(pt.x, pt.y);

		noiseLoop[i] = new HNoiseLoop()
			.relativeVal(h)
			.range(-250, 250)
			.loopLength(10.0) // how many seconds one full loop takes
			.frameRate(24)    // the frame rate the loop is timed for / match it to the frameRate() of the sketch
			.currentStep(i)
		;
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		noiseLoop[i].run();
		d[i].y( noiseLoop[i].cur() ).draw(this.g);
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
