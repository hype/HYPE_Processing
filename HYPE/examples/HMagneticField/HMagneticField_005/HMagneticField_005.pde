import hype.*;
import hype.extended.behavior.HMagneticField;
import hype.extended.behavior.HSwarm;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            numAssets = 930;
HShape[]       d = new HShape[numAssets];
HGridLayout    layout = new HGridLayout().startX(15).startY(30).spacing(29, 29).cols(31);
HMagneticField field;

int            numMagnets = 4;
HRect[]        dMagnet = new HRect[numMagnets];
HSwarm         swarm = new HSwarm().speed(10).turnEase(0.04).twitch(20);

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

	field = new HMagneticField()
		.addPole(w, h, 2)                    // x, y, north polarity / repel
		.addPole(w, h, 2)                    // x, y, north polarity / repel
		.addPole(w, h, -2)                   // x, y, south polarity / attract
		.addPole(w, h, -2)                   // x, y, south polarity / attract
	;

	HShape arrow = new HShape(pathToData + "arrow.svg");

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = arrow.createCopy();
		d[i].enableStyle(false).size(28).anchorAt(H.CENTER).noStroke().fill(255).loc(pt.x, pt.y);
	}

	swarm.addGoal(w, h);

	for (int i = 0; i < numMagnets; ++i) {
		dMagnet[i] = new HRect(14);
		dMagnet[i].rounding(7).strokeWeight(2).stroke(#FFFFFF).fill(#000000).loc( (int)random(stageW), (int)random(stageH) ).anchorAt(H.CENTER);

		swarm.addTarget(dMagnet[i]);
	}
}

void draw() {
	background(clrBg);

	swarm.run();

	for (int i = 0; i < numMagnets; ++i) {
		if (i < 2) dMagnet[i].fill(#FF3300); // repel   = red
		else       dMagnet[i].fill(#237D26); // attract = green

		field.pole(i).loc( dMagnet[i].x(), dMagnet[i].y() );
	}

	for (int i = 0; i < numAssets; ++i) {
		d[i].rotation( field.getRotationDeg(d[i].x(), d[i].y()) ).draw(this.g);
	}

	for (int i = 0; i < numMagnets; ++i) {
		dMagnet[i].draw(this.g);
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
