import hype.*;
import hype.extended.colorist.HColorTransform;
import hype.extended.colorist.HPixelColorist;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int               gridCols = 60;
int               gridRows = 11;
int               numAssets = gridCols * gridRows;
HRect[]           d = new HRect[numAssets];
HGridLayout       layout = new HGridLayout().startX(30).startY(72).spacing(14, 70).cols(gridCols);

PImage            img;                   // the photo the colors come from
HPixelColorist    colors;                // colors an object with the pixel of the photo it sits on
// create an HColorTransform object for each row / it takes the color an object already has and changes it
HColorTransform[] transform = new HColorTransform[gridRows];
// one value for each row / 1.0 = no change, less = darker, more = brighter
float[]           rowPerc = {0.1, 0.3, 0.5, 0.7, 0.9, 1.0, 1.1, 1.3, 1.5, 1.7, 1.9};

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                        // initialize HYPE library
	background(clrBg);

	w = stageW/2;                        // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                        // move the origin (0,0) to the center of the stage / y

	img = loadImage(pathToData + "sintra.jpg");
	img.resize(stageW, stageH);          // the photo is 640 x 640 / make it as big as the stage, so a spot on the stage is the same spot in the photo

	colors = new HPixelColorist(img).fillOnly();

	for (int r = 0; r < gridRows; ++r) {
		// perc = multiply / percR(0.5) keeps half of the red, percR(1.5) makes it half as much again
		// red, green and blue all get the same value here, so a row only gets darker or brighter
		transform[r] = new HColorTransform().fillOnly().percR( rowPerc[r] ).percG( rowPerc[r] ).percB( rowPerc[r] );
	}

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(14, 56);
		d[i].noStroke().loc(pt.x, pt.y);

		colors.applyColor(d[i]);         // first, the color of the photo at this spot

		int row = i / gridCols;          // which row is this object in ? / 60 objects to a row
		transform[row].applyColor(d[i]); // then, change that color with the transform of its row
	}

	noLoop();                            // nothing moves, so draw() only has to run once
}

void draw() {
	background(clrBg);

	image(img, 0, 0);                    // the photo, behind everything

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);               // object.draw(where to draw) / this.g = processing stage
	}

	// two lines around row 6, the middle row / its colors are not changed, so it shows the photo as it is

	strokeWeight(3);
	stroke(#000000, 200);
	line(0, 415, stageW, 415);
	line(0, 485, stageW, 485);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	// strokeWeight(1);
	// stroke(#666666);
	// noFill();
	// line(0, h, stageW, h);
	// line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
