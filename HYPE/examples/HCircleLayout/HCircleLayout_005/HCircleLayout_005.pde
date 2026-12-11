import hype.*;
import hype.extended.behavior.HNoiseLoop;
import hype.extended.layout.HCircleLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 200;
HRect[]       d = new HRect[numAssets];
int           dRadius = 280;        // the radius of the circle before the noise is added
HCircleLayout layout = new HCircleLayout().radius(dRadius).startLoc(stageW/2, stageH/2).angleStep(360.0/numAssets);
HNoiseLoop    noiseLoop;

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

	// HCircleLayout_004 uses useNoise(true) / that noise runs in a straight line, so the last object does not meet the first
	// HNoiseLoop reads its noise around a circle instead / it ends exactly where it started, so the outline closes

	noiseLoop = new HNoiseLoop();
	noiseLoop.range(-150, 150);     // the smallest and biggest value the noise can give / here it is added to the radius
	noiseLoop.noiseDetail(0.05);    // how bumpy the noise is / smaller = smoother, bigger = more jagged
	// noiseLoop.noiseOffset(100);  // move the place the noise is read from / without this the outline is a mirror image of itself, like a snowflake
	noiseLoop.loopLength(1);        // loopLength x frameRate = how many steps one full loop takes
	noiseLoop.frameRate(numAssets); // 1 x numAssets = one step for each object, so the loop closes on the last object

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect(2, 100);
		d[i].rounding(4).noStroke().fill(#ECECEC).anchorAt(H.CENTER);
	}

	placeObjects();
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void placeObjects() {

	// start the layout and the noise again from their first step

	layout.resetIndex();
	noiseLoop.currentStep(0);

	for (int i = 0; i < numAssets; ++i) {

		// move the noise on by one step
		noiseLoop.run();

		// cur() = the value of the noise at this step / push this point in or out
		layout.radius( dRadius + noiseLoop.cur() );

		PVector pt = layout.getNextPoint();

		d[i].rotation( layout.getRotation() ).loc(pt.x, pt.y);
	}
}

void keyPressed() {

	// press the spacebar for a new random noise

	if (key == ' ') {
		noiseSeed( (long)random(100000) );
		placeObjects();
	}
}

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
