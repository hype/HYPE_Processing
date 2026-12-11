import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int         numAssets = 121;
int         numShapes = 6;
int         dSize     = 70;
HShape[]    dShape = new HShape[numShapes];
HShape[]    d = new HShape[numAssets];
HGridLayout layout = new HGridLayout().startX(100).startY(100).spacing(dSize, dSize).cols(11);
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600).fillOnly();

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

	// load the six SVGs once / art1.svg to art6.svg

	for (int i = 0; i < numShapes; ++i) {
		dShape[i] = new HShape(pathToData + "art" + (i+1) + ".svg");
		dShape[i].strokeJoin(ROUND).strokeCap(ROUND).strokeWeight(2).stroke(#000000).anchorAt(H.CENTER).size(dSize);
	}

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		// every cell of the grid gets a copy of one of the six, picked at random
		d[i] = dShape[ (int)random(numShapes) ].createCopy();
		d[i].rotation( ((int)random(4)) * 90 ).loc(pt.x, pt.y);

		// randomColors() gives every piece inside the SVG its own fill from the color pool
		d[i].randomColors(colors);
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
