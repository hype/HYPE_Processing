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
HRect[]      d1 = new HRect[numAssets]; // the first row of objects
HRect[]      d2 = new HRect[numAssets]; // the second row / it starts on the same spots as the first
HNoiseLoop[] noiseLoop1 = new HNoiseLoop[numAssets];
HNoiseLoop[] noiseLoop2 = new HNoiseLoop[numAssets];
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

	w = stageW/2;
	h = stageH/2;

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d1[i] = new HRect(8);
		d1[i].rounding(3).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).loc(pt.x, pt.y);

		noiseLoop1[i] = new HNoiseLoop()
			.relativeVal(h)
			.range(-280, 280)
			.radius(150)
			.currentStep(i)
			.clockwise(true)            // read the noise going clockwise around the circle
		;

		d2[i] = new HRect(8);
		d2[i].rounding(3).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).loc(pt.x, pt.y);

		noiseLoop2[i] = new HNoiseLoop()
			.relativeVal(h)
			.range(-280, 280)
			.radius(150)
			.currentStep(i)
			.clockwise(false)           // read the noise going the other way
		;
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		noiseLoop1[i].run();
		d1[i].y( noiseLoop1[i].cur() ).draw(this.g);

		noiseLoop2[i].run();
		d2[i].y( noiseLoop2[i].cur() ).draw(this.g);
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
