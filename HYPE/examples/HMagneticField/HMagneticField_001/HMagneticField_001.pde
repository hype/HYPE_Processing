import hype.*;
import hype.extended.behavior.HMagneticField;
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

	field = new HMagneticField()
		.addPole(210, 245, 1)  // x, y, north polarity / repel
		.addPole(686, 245, 1)  // x, y, north polarity / repel
		.addPole(210, 686, -1) // x, y, south polarity / attract
		.addPole(686, 686, -1) // x, y, south polarity / attract
	;

	HShape arrow = new HShape(pathToData + "arrow.svg");

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = arrow.createCopy();
		d[i].enableStyle(false).size(28).anchorAt(H.CENTER).noStroke().fill(255).loc(pt.x, pt.y);
		d[i].rotation( field.getRotationDeg(pt.x, pt.y) );
	}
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
