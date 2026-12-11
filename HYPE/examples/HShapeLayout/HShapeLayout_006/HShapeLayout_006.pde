import hype.*;
import hype.extended.behavior.HRotate;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HShapeLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

HImage       hitShape;
HShapeLayout layout;
HColorPool   colors = new HColorPool(#CCE70B, #80C41C, #40A629, #237D26, #FF3300, #FF6600);

// **************************************************

// BLIPS / each blip is 3 objects drawn on the same spot

int          numAssets = 40;                                                  // the most blips that can be on the stage at the same time
HEllipse[]   d1 = new HEllipse[numAssets];                                    // part 1 / a soft circle
HRect[]      d2 = new HRect[numAssets];                                       // part 2 / a diamond
HShape[]     d3 = new HShape[numAssets];                                      // part 3 / a spinning arc
float[]      d1Size = new float[numAssets];                                   // the full size of each part
float[]      d2Size = new float[numAssets];
float[]      d3Size = new float[numAssets];

// **************************************************

// ANIMATION

HTween[]     t1 = new HTween[numAssets];                                      // scales part 1 from 0 to 1 and back / 0 = gone, 1 = full size
HTween[]     t2 = new HTween[numAssets];                                      // scales part 2
HTween[]     t3 = new HTween[numAssets];                                      // scales part 3
HRotate[]    r3 = new HRotate[numAssets];                                     // spins part 3

// **************************************************

// THE LIFE OF A BLIP

final int    WAITING   = 0;                                                   // not on the stage / free to be used
final int    GROWING   = 1;                                                   // scaling up
final int    HOLDING   = 2;                                                   // full size, waiting for holdTime to pass
final int    SHRINKING = 3;                                                   // scaling down

int[]        blipState = new int[numAssets];                                  // where each blip is in its life / all start at WAITING
int[]        blipTimer = new int[numAssets];                                  // the time (milliseconds) each blip started HOLDING
int          holdTime  = 9000;                                                // how long (milliseconds) a blip stays at full size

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

	hitShape = new HImage(pathToData + "theAmericas.png");
	hitShape.size(stageW, stageH);

	layout = new HShapeLayout().target(hitShape);

	for (int i = 0; i < numAssets; ++i) {
		d1[i] = new HEllipse();
		d1[i].noStroke().anchorAt(H.CENTER);

		d2[i] = new HRect();
		d2[i].rounding(7).noStroke().anchorAt(H.CENTER).rotation(45);

		d3[i] = new HShape(pathToData + "arc" + ((int)random(3)+1) + ".svg"); // pick 1 of the 3 arcs / arc1.svg, arc2.svg, arc3.svg

		t1[i] = new HTween();
		t2[i] = new HTween();
		t3[i] = new HTween();
		r3[i] = new HRotate();
	}
}

void draw() {
	background(clrBg);

	hitShape.draw(this.g);

	if (random(1) <= 1.0/40) startBlip();                                     // a 1 in 40 chance, every frame, that a new blip appears

	for (int i = 0; i < numAssets; ++i) {
		if (blipState[i] == WAITING) continue;                                // this blip is not on the stage / skip it

		if (!t1[i].isDone()) t1[i].run();
		if (!t2[i].isDone()) t2[i].run();
		if (!t3[i].isDone()) t3[i].run();
		r3[i].run();

		d1[i].size( d1Size[i] * t1[i].cur() ).draw(this.g);
		d2[i].size( d2Size[i] * t2[i].cur() ).draw(this.g);
		d3[i].size( d3Size[i] * t3[i].cur() ).rotation( r3[i].cur() ).draw(this.g);

		// move the blip on to the next part of its life

		if (blipState[i] == GROWING && t1[i].isDone()) {
			blipState[i] = HOLDING;
			blipTimer[i] = millis();
		}
		else if (blipState[i] == HOLDING && millis() - blipTimer[i] >= holdTime) {
			blipState[i] = SHRINKING;
			t1[i].start(1).end(0).ease(0.03).spring(0.5).reset();             // reset() = run the tween again from its start value
			t2[i].start(1).end(0).ease(0.035).spring(0.55).reset();
			t3[i].start(1).end(0).ease(0.1).spring(0.5).reset();
		}
		else if (blipState[i] == SHRINKING && t1[i].isDone()) {
			blipState[i] = WAITING;
		}
	}

	visualizeHelper();
}

// **************************************************

void startBlip() {

	// find a blip that is WAITING / if every blip is busy, do nothing

	int i = 0;
	while (i < numAssets && blipState[i] != WAITING) ++i;
	if (i == numAssets) return;

	// ask the layout for a random point on the image

	PVector pt = layout.getNextPoint();
	if ( !layout.hasPoint() ) return;

	// give the 3 parts a new size, color and location

	int ranScale = 7+((int)random(5)*4);

	d1Size[i] = ((ranScale * 1.5) + ((int)random(5)*7)) * 2;
	d2Size[i] = ranScale;
	d3Size[i] = 42 * (0.5+((int)random(3)*0.25));

	d1[i].fill(colors.getColor(), 126).loc(pt.x, pt.y);
	d2[i].fill(colors.getColor(), 200).loc(pt.x, pt.y);
	d3[i].loc(pt.x, pt.y);

	// spin the arc at a random speed / left or right, never 0

	int ranRotation = (int)random(-6, 6);
	if (ranRotation == 0) ranRotation = 1;
	r3[i].speedZ(ranRotation);

	// scale the 3 parts up from nothing / each with its own ease and spring

	t1[i].start(0).end(1).ease(0.03).spring(0.8).reset();
	t2[i].start(0).end(1).ease(0.035).spring(0.9).reset();
	t3[i].start(0).end(1).ease(0.1).spring(0.5).reset();

	blipState[i] = GROWING;
}

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
