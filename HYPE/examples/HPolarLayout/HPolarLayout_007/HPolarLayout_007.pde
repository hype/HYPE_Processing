import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.layout.HPolarLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 1100;
HRect[]       d = new HRect[numAssets];
float[]       dScale = new float[numAssets];
int           dSize = 14;
HPolarLayout  layout = new HPolarLayout().length(0.35).angleStepDeg(572.958).startLoc(stageW/2, stageH/2).scale(0.0036);
int           clrHue = 0;

// **************************************************

HOscillator[] oscS = new HOscillator[numAssets]; // scale
HOscillator[] oscR = new HOscillator[numAssets]; // rotation

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);
	colorMode(HSB, 360, 100, 100);

	w = stageW/2;
	h = stageH/2;

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();
		dScale[i]  = layout.getScale();          // remember the scale the layout gave this object / the oscillator multiplies it in draw()

		d[i] = new HRect(dSize);
		d[i].rounding(4).noStroke().fill(#FFFFFF).anchorAt(H.CENTER).loc(pt.x, pt.y);

		oscS[i] = new HOscillator().range(0.1, 2).speed(2).freq(1).currentStep(i);
		oscR[i] = new HOscillator().range(-180, 180).speed(0.5).freq(1).currentStep(i);
	}
}

void draw() {
	background(clrBg);

	clrHue++;
	if (clrHue > 360) clrHue = 0;

	for (int i = 0; i < numAssets; ++i) {
		color _c = color(clrHue, random(50, 100), random(75, 100));

		oscS[i].run();
		oscR[i].run();
		d[i].size( dSize * dScale[i] * oscS[i].cur() ).rotation( oscR[i].cur() ).fill(_c).draw(this.g);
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
