import hype.*;
import hype.extended.colorist.HPixelColorist;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            cellSize = 35;                   // the size of each object
int            gridCols = 24;
int            numAssets = gridCols * gridCols; // 24 across x 24 down
HRect[]        d = new HRect[numAssets];
HGridLayout    layout = new HGridLayout().startX(36).startY(36).spacing(cellSize+1, cellSize+1).cols(gridCols);
HPixelColorist colors;                          // colors an object with the pixel of the photo it sits on

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                               // initialize HYPE library
	background(clrBg);

	w = stageW/2;                               // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                               // move the origin (0,0) to the center of the stage / y

	// create an HPixelColorist object / give it the photo to read its colors from
	// size(stageW, stageH) stretches the photo to the size of the stage, so a spot on the stage is the same spot in the photo

	colors = new HPixelColorist(pathToData + "sintra.jpg")
		.size(stageW, stageH)
		.fillOnly()                             // color the fill, leave the stroke alone
		// .strokeOnly()
		// .fillAndStroke()
	;

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();     // ask the layout for the next spot on the grid

		d[i] = new HRect();                     // create an HRect object
		d[i].rounding(6);                       // set the corner rounding
		d[i].noStroke();                        // remove the stroke
		d[i].size(cellSize);                    // set the size of the object
		d[i].anchorAt(H.CENTER);                // set the anchor point of the object
		d[i].loc(pt.x, pt.y);                   // set the location (x,y) of the object

		colors.applyColor(d[i]);                // color the object with the pixel under it / so loc() has to come first
	}

	noLoop();                                   // nothing moves, so draw() only has to run once
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);                      // object.draw(where to draw) / this.g = processing stage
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
