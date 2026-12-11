import hype.*;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int         numAssets = 121;
int         dSize     = 70;
HShape      d1;
HShape[]    d = new HShape[numAssets];
HGridLayout layout = new HGridLayout().startX(100).startY(100).spacing(dSize, dSize).cols(11);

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

	// load the SVG once / enableStyle(false) drops the colors saved in the file, so stroke() and fill() take over

	d1 = new HShape(pathToData + "art6.svg");
	d1.enableStyle(false).stroke(#999999).fill(#242424).anchorAt(H.CENTER).size(dSize);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		// every cell of the grid gets a copy / turned 0, 90, 180 or 270 degrees
		d[i] = d1.createCopy();
		d[i].rotation( ((int)random(4)) * 90 ).loc(pt.x, pt.y);
	}

	// nothing moves, so draw() only has to run once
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
