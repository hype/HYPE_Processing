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
int           dRadius = 250;                           // the radius of the circle before the noise is added
HCircleLayout layout = new HCircleLayout().radius(dRadius).startLoc(stageW/2, stageH/2).angleStep(360.0/numAssets);

// **************************************************

// ANIMATION

HNoiseLoop[]  noiseLoop = new HNoiseLoop[numAssets];   // one HNoiseLoop for each object
int           loopSteps = 600;                         // how many frames one full loop of the animation takes / 600 frames = 10 seconds
int           loopStep = 0;                            // how far around the loop the animation is / counts 0 to loopSteps, then starts again

// **************************************************

// NOISE PREVIEW

PImage        noiseMap;                                // a picture of the noise that noiseLoop reads its values from
int           noiseMapSize = 250;                      // the size of the picture on the stage
int           noiseMapX = 10;                          // where the picture sits / the upper left corner
int           noiseMapY = 10;
float         noiseMapSpan;                            // how much of the noise the picture shows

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
		d[i] = new HEllipse(5);
		d[i].noStroke().fill(#ECECEC).anchorAt(H.CENTER);

		noiseLoop[i] = new HNoiseLoop();
		noiseLoop[i].range(-200, 0);                   // the smallest and biggest value the noise can give / here it is added to the radius
		noiseLoop[i].noiseDetail(0.01);                // how bumpy the noise is / smaller = smoother, bigger = more jagged
		noiseLoop[i].noiseOffset(100);                 // move the place the noise is read from / without this the outline is a mirror image of itself, like a snowflake
		noiseLoop[i].loopLength(loopSteps);            // loopLength x frameRate = how many steps one full loop takes
		noiseLoop[i].frameRate(1);                     // loopSteps x 1 = one step for each frame of the animation

		// spread the objects evenly around the loop, so the last object meets the first
		// currentStep() counts every step twice, so the spacing is divided by 2

		noiseLoop[i].currentStep( i * loopSteps / numAssets / 2 );
	}

	makeNoiseMap();
}

void draw() {
	background(clrBg);

	visualizeNoise();

	layout.resetIndex();                               // start the layout again from its first point, every frame

	for (int i = 0; i < numAssets; ++i) {
		noiseLoop[i].run();                            // move this object's noise on by one step
		layout.radius( dRadius + noiseLoop[i].cur() ); // cur() = the value of the noise at this step / push this point in or out

		PVector pt = layout.getNextPoint();

		d[i].loc(pt.x, pt.y).draw(this.g);
	}

	loopStep = (loopStep + 1) % loopSteps;             // count the frames / % loopSteps = back to 0 at the end of the loop

	visualizeHelper();
}

// **************************************************

void keyPressed() {

	// press the spacebar for a new random noise
	// the animation carries on from where it is

	if (key == ' ') {
		noiseSeed( (long)random(100000) );
		makeNoiseMap();
	}
}

void makeNoiseMap() {

	// every noiseLoop reads its values around the same circle in the noise
	// the size of that circle is radius() x noiseDetail()

	float rx = noiseLoop[0].radius() * noiseLoop[0].noiseDetailX();
	float ry = noiseLoop[0].radius() * noiseLoop[0].noiseDetailY();

	// show a little more of the noise than the circle covers

	noiseMapSpan = max(rx, ry) * 1.25;

	// paint the noise into the picture, one pixel at a time
	// set(x, y, color) colors one pixel of the picture
	// dark = a small value, bright = a big value
	// noiseOffset() moves the middle of the picture to another place in the noise

	noiseMap = createImage(noiseMapSize, noiseMapSize, RGB);

	for (int y = 0; y < noiseMapSize; ++y) {
		for (int x = 0; x < noiseMapSize; ++x) {
			float nx = noiseLoop[0].noiseOffsetX() + map(x, 0, noiseMapSize, -noiseMapSpan, noiseMapSpan);
			float ny = noiseLoop[0].noiseOffsetY() + map(y, 0, noiseMapSize, -noiseMapSpan, noiseMapSpan);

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

	// one dot for every object, on the spot in the noise where its value is being read this frame
	// the dots travel around the circle as the animation runs / one full trip = one loop
	// the orange dot is the first object, with a line to it so it is easy to follow

	float rx       = noiseLoop[0].radius() * noiseLoop[0].noiseDetailX();
	float ry       = noiseLoop[0].radius() * noiseLoop[0].noiseDetailY();
	float stepSize = 360.0 / loopSteps;
	float cx       = noiseMapX + noiseMapSize/2;
	float cy       = noiseMapY + noiseMapSize/2;

	for (int i = numAssets-1; i >= 0; --i) {

		// where this object started on the loop, plus how far the animation has moved on

		float a  = radians( ((i * loopSteps / numAssets) + loopStep) * stepSize );
		float px = noiseMapX + map(cos(a) * rx, -noiseMapSpan, noiseMapSpan, 0, noiseMapSize);
		float py = noiseMapY + map(sin(a) * ry, -noiseMapSpan, noiseMapSpan, 0, noiseMapSize);

		if (i == 0) {
			stroke(#FF3300);
			line(cx, cy, px, py);
			noStroke();
			fill(#FF3300);
			ellipse(px, py, 9, 9);
		} else {
			noStroke();
			fill(#0095A8);
			ellipse(px, py, 4, 4);
		}
	}

	hint(ENABLE_DEPTH_TEST);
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
