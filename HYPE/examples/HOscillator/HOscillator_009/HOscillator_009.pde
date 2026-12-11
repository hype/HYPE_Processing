import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #111111;

// **************************************************

int           numAssets = 53;
HPath[]       d = new HPath[numAssets];
HOscillator[] oscR = new HOscillator[numAssets];
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #FF3300, #FF3300, #242424, #333333, #666666);
int           starScale = 1120;
int           starOffset = 21;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HPath();
		d[i].star(5, 0.5, -90).size(starScale).noStroke().fill( colors.getColor(i*250) ).anchorAt(H.CENTER).loc(w, h);

		oscR[i] = new HOscillator().range(-20, 20).speed(0.4).freq(8).currentStep(i);

		starScale -= starOffset;
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscR[i].run();
		d[i].rotation( oscR[i].cur() ).draw(this.g);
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
