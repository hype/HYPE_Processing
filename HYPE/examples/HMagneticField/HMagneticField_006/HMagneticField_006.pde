import hype.*;
import hype.extended.behavior.HMagneticField;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            numAssets = 2500;
HShape[]       d = new HShape[numAssets];
HGridLayout    layout = new HGridLayout().startX(-84).startY(-84).spacing(22, 22).cols(50);
HMagneticField field;
int            numMagnets = 10;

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
		d[i].rotation( field.getRotationDeg(pt.x, pt.y) );
	}

	noLoop();
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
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
