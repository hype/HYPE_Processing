import hype.*;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;              // how many objects to place on the sphere
HBox[]        d = new HBox[numAssets];      // declare an array of HBox objects
HSphereLayout layout = new HSphereLayout()  // create an HSphereLayout object / with no other settings it makes 10 rows of 10 points
	.startLoc(stageW/2, stageH/2, 0)        // set the center of the sphere (x,y,z)
	.radius(280)                            // set the radius of the sphere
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
		PVector pt = layout.getNextPoint(); // ask the layout for the next point on the sphere

		d[i] = new HBox();                  // create an HBox object
		d[i].size(14);                      // set the size of the object
		d[i].noStroke();                    // remove the stroke
		d[i].loc(pt.x, pt.y, pt.z);         // set the location (x,y,z) of the object
	}
}

void draw() {
	background(clrBg);

	push();
		if (mousePressed) {                 // hold the mouse button down and move the mouse to look around the sphere
			translate(w, h);
			rotateX( map(mouseY, 0, stageH, -PI, PI) );
			rotateY( map(mouseX, 0, stageW, -PI, PI) );
			translate(-w, -h);
		}

		lights();

		for (int i = 0; i < numAssets; ++i) {
			d[i].draw(this.g);              // object.draw(where to draw) / this.g = processing stage
		}

		visualizeHelper();
	pop();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	noFill();
	stroke(#FF0000);
	line(0, h, stageW, h);
	stroke(#00FF00);
	line(w, 0, w, stageH);
	stroke(#0000FF);
	line(w, h, -450, w, h, 450);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
