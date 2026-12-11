import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HShapeLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect        hitShape;                                    // the shape we want to fill with objects
int          numAssets = 200;                             // how many objects to place inside the shape
HRect[]      d = new HRect[numAssets];                    // declare an array of HRect objects
HShapeLayout layout;                                      // declare an HShapeLayout object / it hands out random points that land inside a shape
HColorPool   colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                                         // initialize HYPE library
	background(clrBg);

	w = stageW/2;                                         // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                                         // move the origin (0,0) to the center of the stage / y

	hitShape = new HRect(560, 448);                       // create the shape to fill / an HRect with width 560, height 448
	hitShape.noStroke();                                  // remove the stroke
	hitShape.fill(#237D26);                               // set the fill color
	hitShape.anchorAt(H.CENTER);                          // set the anchor point to the center of the object
	hitShape.loc(w, h);                                   // set the location (x,y) of the object

	layout = new HShapeLayout();                          // create the HShapeLayout object
	layout.target(hitShape);                              // tell the layout which shape to fill / do this after the shape has its size and location

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();               // ask the layout for a random point inside the shape

		d[i] = new HRect();                               // create an HRect object
		d[i].rounding(7);                                 // set corner rounding
		d[i].noStroke();                                  // remove the stroke
		d[i].fill( colors.getColor() );                   // set the fill color / a random color from the pool
		d[i].anchorAt(H.CENTER);                          // set the anchor point to the center of the object
		d[i].size( 7+((int)random(10)*7) );               // set the size / 10 possible random sizes = 7, 14, 21 ... 70
		d[i].rotation(45);                                // set rotation of the rect
		d[i].loc(pt.x, pt.y);                             // set the location (x,y) of the object

		if ( !layout.hasPoint() ) d[i].visibility(false); // hasPoint() is false when the layout could not find a point / hide the object
	}
}

void draw() {
	background(clrBg);

	hitShape.draw(this.g);                                // object.draw(where to draw) / this.g = processing stage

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
