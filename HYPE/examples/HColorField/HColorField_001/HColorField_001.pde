import hype.*;
import hype.extended.colorist.HColorField;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 10000;                // how many objects to make / 100 across x 100 down
HRect[]     d = new HRect[numAssets];
HGridLayout layout = new HGridLayout().startX(50).startY(50).spacing(8, 8).cols(100);

// create an HColorField object / it colors an object by how close the object is to the color points
// HColorField(width, height) = the size of the area the field covers
// addPoint(x, y, color, radius) = put a color at this spot
// radius = how far the color reaches, as a share of the corner-to-corner size of the field / 0.5 = half of it

HColorField colors = new HColorField(stageW, stageH)
	.addPoint(0, stageH/2, #FF0066, 0.5)      // pink, at the middle of the left edge
	.addPoint(stageW, stageH/2, #3300FF, 0.5) // blue, at the middle of the right edge
	.fillOnly()                               // color the fill, leave the stroke alone
	// .strokeOnly()
	// .fillAndStroke()
;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                             // initialize HYPE library
	background(clrBg);

	w = stageW/2;                             // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                             // move the origin (0,0) to the center of the stage / y

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();   // ask the layout for the next spot on the grid

		d[i] = new HRect();                   // create an HRect object
		d[i].noStroke();                      // remove the stroke
		d[i].fill(#000000);                   // the color to start from / the field blends this towards the colors of its points
		d[i].size(7);                         // set the size of the object
		d[i].loc(pt.x, pt.y);                 // set the location (x,y) of the object

		colors.applyColor(d[i]);              // color the object from where it sits in the field / so loc() has to come first
	}

	noLoop();                                 // nothing moves, so draw() only has to run once
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);                    // object.draw(where to draw) / this.g = processing stage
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
