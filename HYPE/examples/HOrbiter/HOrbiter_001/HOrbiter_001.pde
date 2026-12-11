import hype.*;
import hype.extended.behavior.HOrbiter;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect    d1;                    // declare an HRect object/drawable
HOrbiter orb;                   // declare an HOrbiter object / a point that travels round a circle

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);               // initialize HYPE library
	background(clrBg);

	w = stageW/2;               // move the origin (0,0) to the center of the stage / x
	h = stageH/2;               // move the origin (0,0) to the center of the stage / y

	d1 = new HRect(70);         // create an HRect object
	d1.rounding(6);             // set the corner rounding
	d1.noStroke();              // remove the stroke
	d1.fill(#FF3300);           // set the fill color
	d1.anchorAt(H.CENTER);      // set the anchor point of the object
	d1.rotation(45);            // set the rotation of the object

	orb = new HOrbiter(w, h);   // create an HOrbiter object / (x, y) = the center of the circle
	orb.radius(300);            // how big the circle is
	orb.speed(1);               // how many degrees the point moves round the circle each frame
}

void draw() {
	background(clrBg);

	// show the circle the point travels round

	strokeWeight(1);
	stroke(#666666);
	noFill();
	ellipse(w, h, 600, 600);

	orb.run();                  // move the point on by one step
	d1.loc( orb.x(), orb.y() ); // read where the point is now, and put the object there
	d1.draw(this.g);            // object.draw(where to draw) / this.g = processing stage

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
