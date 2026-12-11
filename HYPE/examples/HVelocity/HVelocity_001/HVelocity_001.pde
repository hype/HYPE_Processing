import hype.*;
import hype.extended.behavior.HVelocity;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect     d1;                                      // declare an HRect object/drawable
HVelocity velocity;                                // declare an HVelocity object / a point that moves at a speed, in a direction

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                                  // initialize HYPE library
	background(clrBg);

	w = stageW/2;                                  // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                                  // move the origin (0,0) to the center of the stage / y

	d1 = new HRect(100);                           // create an HRect object
	d1.rounding(6);                                // set the corner rounding
	d1.noStroke();                                 // remove the stroke
	d1.fill(#FF3300);                              // set the fill color
	d1.anchorAt(H.CENTER);                         // set the anchor point of the object
	d1.rotation(45);                               // set the rotation of the object

	velocity = new HVelocity();                    // create an HVelocity object
	velocity.loc(0, h);                            // where the point starts / the middle of the left edge
	velocity.velocity(4, 0);                       // (speed, direction) / speed = pixels each frame / direction in degrees, 0 = right, 90 = down
}

void draw() {
	background(clrBg);

	velocity.run();                                // move the point on by one step

	if (velocity.x() > stageW) velocity.loc(0, h); // off the right edge ? start again on the left

	d1.loc( velocity.x(), velocity.y() );          // read where the point is now, and put the object there
	d1.draw(this.g);                               // object.draw(where to draw) / this.g = processing stage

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
