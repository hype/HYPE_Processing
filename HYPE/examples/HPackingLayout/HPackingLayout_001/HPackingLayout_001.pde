import hype.*;
import hype.extended.layout.HPackingLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int            numAssets = 300;              // how many circles to pack onto the stage
HEllipse[]     d = new HEllipse[numAssets];  // declare an array of HEllipse objects
HPackingLayout layout = new HPackingLayout() // create an HPackingLayout object / it fills the stage with circles that never overlap
	.maxSize(350)                            // set the size of the biggest circle
	.minSize(3)                              // set the size of the smallest circle
	.numTries(1500)                          // set how many random spots to try before making the circles smaller
	.numItems(numAssets)                     // set how many circles to pack / match this to the number of objects
;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                            // initialize HYPE library
	background(clrBg);

	w = stageW/2;                            // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                            // move the origin (0,0) to the center of the stage / y

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HEllipse();               // create an HEllipse object
		d[i].noStroke();                     // remove the stroke
		d[i].fill(#FFFFFF);                  // set the fill color
		d[i].anchorAt(H.CENTER);             // set the anchor point to the center of the object
	}

	packCircles();
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);                   // object.draw(where to draw) / this.g = processing stage
	}

	visualizeHelper();
}

// **************************************************

void packCircles() {
	for (int i = 0; i < numAssets; ++i) {
		// ask the layout for the center of the next circle
		PVector pt = layout.getNextPoint();

		// did the layout find room for this circle ?
		if ( layout.hasPoint() ) {
			// show the object
			d[i].visibility(true);
			// getSize() = the size of the circle we just got
			d[i].size( layout.getSize() );
			// set the location (x,y) of the object
			d[i].loc(pt.x, pt.y);
		} else {
			// no room left / hide the object
			d[i].visibility(false);
		}
	}
}

void mousePressed() {
	// throw the circles away and pack a new set
	layout.reset();
	packCircles();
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
