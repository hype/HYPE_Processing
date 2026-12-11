import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HHexLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 169;                 // 169 = the center, plus 7 full rings around it
HPath[]    d = new HPath[numAssets];        // declare an array of HPath objects
HHexLayout layout = new HHexLayout()        // create an HHexLayout object
	.spacing(28)                            // set the distance between one object and the next
	.startLoc(stageW/2, stageH/2)           // set the center of the layout (x,y)
;
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #CCCCCC, #999999, #666666, #4D4D4D, #333333);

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
		PVector pt = layout.getNextPoint(); // ask the layout for the next point / starts in the center and winds outwards ring by ring

		d[i] = new HPath();                 // create an HPath object
		d[i].polygon(6);                    // make it a polygon with 6 sides / a hexagon
		d[i].noStroke();                    // remove the stroke
		d[i].fill( colors.getColor() );     // set the fill color / a random color from the pool
		d[i].anchorAt(H.CENTER);            // set the anchor point to the center of the object
		d[i].size(49);                      // set the size of the object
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
