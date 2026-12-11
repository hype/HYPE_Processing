import hype.*;
import hype.extended.layout.HPolarLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 300;               // how many objects to place on the spiral
HRect[]      d = new HRect[numAssets];      // declare an array of HRect objects
HPolarLayout layout = new HPolarLayout()    // create an HPolarLayout object / a spiral that winds out from its center
	.length(1.4)                            // set how far each point moves out from the one before
	.angleStepDeg(5.73)                     // set the angle (degrees) between one point and the next
	.startLoc(stageW/2, stageH/2)           // set the center of the spiral (x,y)
;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                           // initialize HYPE library
	background(clrBg);

	w = stageW/2;                           // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                           // move the origin (0,0) to the center of the stage / y

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint(); // ask the layout for the next point on the spiral / the first point is the center

		d[i] = new HRect(14);               // create an HRect object with size 14
		d[i].rounding(4);                   // set corner rounding
		d[i].noStroke();                    // remove the stroke
		d[i].fill(#ECECEC);                 // set the fill color
		d[i].anchorAt(H.CENTER);            // set the anchor point to the center of the object
		d[i].loc(pt.x, pt.y);               // set the location (x,y) of the object
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);                  // object.draw(where to draw) / this.g = processing stage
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
