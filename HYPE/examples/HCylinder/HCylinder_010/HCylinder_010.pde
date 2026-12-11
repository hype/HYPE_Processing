import hype.*;
import hype.extended.behavior.HOscillator;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

PImage        i1;

int           numAssets = 25;
HCylinder[]   d     = new HCylinder[numAssets];
HOscillator[] oscRX = new HOscillator[numAssets];
HOscillator[] oscRY = new HOscillator[numAssets];
HOscillator[] oscRZ = new HOscillator[numAssets];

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

	i1 = loadImage(pathToData + "tex5.png"); // image used for HCylinder texture

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HCylinder();              // create an HCylinder object
		d[i].size(250+(i*5));                // set the size of the object
		d[i].stroke(#CCCCCC);                // set the stroke color
		d[i].fill(#FF3300);                  // set the fill color
		d[i].loc(w, h);                      // set the location (x,y) of the object
		d[i].texture(i1);                    // set the texture of the object

		oscRX[i] = new HOscillator().range(-360, 360).speed(0.1).freq(1).currentStep(i*1.25);
		oscRY[i] = new HOscillator().range(-360, 360).speed(0.2).freq(1).currentStep(i*1.25);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.3).freq(1).currentStep(i*1.25);
	}
}

void draw() {
	background(clrBg);

	lights();

	for (int i = 0; i < numAssets; ++i) {
		oscRX[i].run();
		oscRY[i].run();
		oscRZ[i].run();

		d[i].rotationX(oscRX[i].cur());
		d[i].rotationY(oscRY[i].cur());
		d[i].rotationZ(oscRZ[i].cur());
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
