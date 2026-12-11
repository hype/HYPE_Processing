import hype.*;
import hype.extended.behavior.HNoiseLoop;
import hype.extended.layout.HCircleLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
HEllipse[]    d = new HEllipse[numAssets];
int           dRadius = 200;        // the radius of the circle before the noise is added
HCircleLayout layout = new HCircleLayout().radius(dRadius).startLoc(stageW/2, stageH/2).angleStep(360.0/numAssets);
HNoiseLoop    noiseLoop;

// **************************************************

// NOISE PREVIEW

PImage        noiseMap;             // a picture of the noise that noiseLoop reads its values from
int           noiseMapSize = 250;   // the size of the picture on the stage
int           noiseMapX = 10;       // where the picture sits / the upper left corner
int           noiseMapY = 10;
float         noiseMapSpan;         // how much of the noise the picture shows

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

	noiseLoop = new HNoiseLoop();
	noiseLoop.range(10, 100);       // the smallest and biggest value the noise can give / here it is added to the radius
	noiseLoop.noiseDetail(0.05);    // how bumpy the noise is / smaller = smoother, bigger = more jagged
	// noiseLoop.noiseOffset(100);  // move the place the noise is read from / without this the outline is a mirror image of itself, like a snowflake
	noiseLoop.loopLength(1);        // loopLength x frameRate = how many steps one full loop takes
	noiseLoop.frameRate(numAssets); // 1 x numAssets = one step for each object, so the loop closes on the last object

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse(5);
		d[i].noStroke().fill(#ECECEC).anchorAt(H.CENTER);
	}

	placeObjects();
	makeNoiseMap();
}

void draw() {
	background(clrBg);

	visualizeNoise();

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void placeObjects() {
	layout.resetIndex();
	noiseLoop.currentStep(0);

	for (int i = 0; i < numAssets; ++i) {
		noiseLoop.run();
		layout.radius( dRadius + noiseLoop.cur() );
		PVector pt = layout.getNextPoint();
		d[i].rotation( layout.getRotation() ).loc(pt.x, pt.y);
	}
}

void makeNoiseMap() {

	// noiseLoop reads its values around a circle in the noise
	// the size of that circle is radius() x noiseDetail()

	float rx = noiseLoop.radius() * noiseLoop.noiseDetailX();
	float ry = noiseLoop.radius() * noiseLoop.noiseDetailY();

	// show a little more of the noise than the circle covers

	noiseMapSpan = max(rx, ry) * 1.25;

	// paint the noise into the picture, one pixel at a time
	// set(x, y, color) colors one pixel of the picture
	// dark = a small value, bright = a big value
	// noiseOffset() moves the middle of the picture to another place in the noise

	noiseMap = createImage(noiseMapSize, noiseMapSize, RGB);

	for (int y = 0; y < noiseMapSize; ++y) {
		for (int x = 0; x < noiseMapSize; ++x) {
			float nx = noiseLoop.noiseOffsetX() + map(x, 0, noiseMapSize, -noiseMapSpan, noiseMapSpan);
			float ny = noiseLoop.noiseOffsetY() + map(y, 0, noiseMapSize, -noiseMapSpan, noiseMapSpan);

			noiseMap.set(x, y, color( noise(nx, ny) * 255 ));
		}
	}
}

void visualizeNoise() {

	// draw this flat, on top of everything else

	hint(DISABLE_DEPTH_TEST);

	// the picture of the noise, with a thin frame

	image(noiseMap, noiseMapX, noiseMapY);

	strokeWeight(1);
	stroke(#666666);
	noFill();
	rect(noiseMapX, noiseMapY, noiseMapSize, noiseMapSize);

	// one dot for every object, on the spot in the noise where its value was read
	// the orange dot is the first object / the dots run around the circle in the same order as the objects

	float rx       = noiseLoop.radius() * noiseLoop.noiseDetailX();
	float ry       = noiseLoop.radius() * noiseLoop.noiseDetailY();
	float stepSize = 360.0 / (noiseLoop.loopLength() * noiseLoop.frameRate());

	noStroke();

	for (int i = numAssets-1; i >= 0; --i) {
		float a  = radians(i * stepSize);
		float px = noiseMapX + map(cos(a) * rx, -noiseMapSpan, noiseMapSpan, 0, noiseMapSize);
		float py = noiseMapY + map(sin(a) * ry, -noiseMapSpan, noiseMapSpan, 0, noiseMapSize);

		if (i == 0) {
			fill(#FF3300);
			ellipse(px, py, 9, 9);
		} else {
			fill(#0095A8);
			ellipse(px, py, 4, 4);
		}
	}

	hint(ENABLE_DEPTH_TEST);
}

void keyPressed() {
	if (key == ' ') {
		noiseSeed( (long)random(100000) );
		placeObjects();
		makeNoiseMap();
	}
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// visualize the circle radius

	ellipse(w,h,dRadius*2,dRadius*2);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
