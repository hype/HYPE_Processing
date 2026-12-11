import hype.*;
import hype.extended.layout.HCircleLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 50;               // how many objects to place on the circle
HRect[]       d = new HRect[numAssets];     // declare an array of HRect objects
HCircleLayout layout = new HCircleLayout()  // create an HCircleLayout object
	.radius(300)                            // set the radius of the circle
	.startX(stageW/2)                       // set the center of the circle / x
	.startY(stageH/2)                       // set the center of the circle / y
	.angleStep(360.0/numAssets)             // set the angle (degrees) between each object / 360 = full circle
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
		PVector pt = layout.getNextPoint(); // ask the layout for the next point on the circle

		d[i] = new HRect(20);               // create an HRect object with size 20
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
