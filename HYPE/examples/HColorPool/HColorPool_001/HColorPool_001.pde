import hype.*;
import hype.extended.behavior.HRotate;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 100;                                       // how many objects to make
HDrawable[] d = new HDrawable[numAssets];                          // HDrawable = any HYPE shape / this array holds both HRect and HEllipse objects
float[]     dRotation = new float[numAssets];                      // the rotation each object starts with
HRotate[]   r = new HRotate[numAssets];                            // one HRotate for each object
// create an HColorPool object / a list of colors to pick from
HColorPool  colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                                                  // initialize HYPE library
	background(clrBg);

	w = stageW/2;                                                  // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                                                  // move the origin (0,0) to the center of the stage / y

	for (int i = 0; i < numAssets; ++i) {
		if ((int)random(14) == 0) d[i] = new HRect().rounding(14); // about 1 object in 14 is a rounded rect
		else                      d[i] = new HEllipse();           // the rest are circles

		int _s = 35+((int)random(3)*35);                           // 3 possible random sizes = 35, 70, 105

		d[i].noStroke();                                           // remove the stroke
		d[i].fill( colors.getColor() );                            // set the fill color / getColor() = a random color from the pool
		d[i].size(_s);                                             // set the size of the object
		d[i].anchor(_s/4, _s/4);                                   // set the anchor point (x,y) / a quarter of the way in, so the object spins off-center
		d[i].loc( (int)random(stageW), (int)random(stageH) );      // set the location (x,y) of the object / a random spot on the stage

		dRotation[i] = (int)random(360);                           // pick a random rotation to start from
		r[i] = new HRotate().speedZ( random(-4, 4) );              // create an HRotate object / a random speed, left or right
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		r[i].run();                                                // move the rotation on by its speed
		d[i].rotation( dRotation[i] + r[i].cur() ).draw(this.g);   // object.draw(where to draw) / this.g = processing stage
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
