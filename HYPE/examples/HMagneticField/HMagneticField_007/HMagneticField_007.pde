import hype.*;
import hype.extended.behavior.HMagneticField;
import hype.extended.behavior.HSwarm;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #000000;
String pathToData = "../data/";

// **************************************************

int            numAssets = 2500;
HShape[]       d = new HShape[numAssets];
HGridLayout    layout = new HGridLayout().startX(-84).startY(-84).spacing(22, 22).cols(50);
HMagneticField field;

int            numMagnets = 10;
HRect[]        dMagnet = new HRect[numMagnets];
HSwarm         swarm = new HSwarm().speed(10).turnEase(0.03).twitch(20);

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

	field = new HMagneticField();

	for (int i = 0; i < numMagnets; ++i) {
		// x, y, north polarity / strength =  3 / repel
		if ( (int)random(2) == 0 ) field.addPole( (int)random(stageW), (int)random(stageH), 3 );
		// x, y, south polarity / strength = -3 / attract
		else                       field.addPole( (int)random(stageW), (int)random(stageH), -3 );
	}

	HShape arrow = new HShape(pathToData + "arrow.svg");

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = arrow.createCopy();
		d[i].enableStyle(false).size(28).noStroke().anchor(-28, -28).loc(pt.x, pt.y);
	}

	swarm.addGoal(w, h);

	for (int i = 0; i < numMagnets; ++i) {
		dMagnet[i] = new HRect(7);
		dMagnet[i].loc( (int)random(stageW), (int)random(stageH) );

		swarm.addTarget(dMagnet[i]);
	}
}

void draw() {
	background(clrBg);

	swarm.run();

	for (int i = 0; i < numMagnets; ++i) {
		field.pole(i).loc( dMagnet[i].x(), dMagnet[i].y() );
	}

	for (int i = 0; i < numAssets; ++i) {
		d[i].rotation( field.getRotationDeg(d[i].x(), d[i].y()) ).draw(this.g);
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
