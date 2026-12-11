import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HPolarLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 600;
HPath[]       d = new HPath[numAssets];
int           dSize = 70;
HPolarLayout  layout = new HPolarLayout().length(0.7).angleStepDeg(5.73).startLoc(stageW/2, stageH/2);
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

// **************************************************

HOscillator[] oscS = new HOscillator[numAssets]; // scale
HOscillator[] oscR = new HOscillator[numAssets]; // rotation
HOscillator[] oscZ = new HOscillator[numAssets]; // z position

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
		PVector pt = layout.getNextPoint();

		d[i] = new HPath();
		// anchor(x, y) / the anchor sits outside the shape, so each hexagon swings around it
		d[i].polygon(6).strokeWeight(1).stroke( colors.getColor(i*100) ).fill(#181818).size(dSize).anchor(dSize/2, -dSize*2).loc(pt.x, pt.y);

		oscS[i] = new HOscillator().range(0.25, 1.25).speed(0.7).freq(5).currentStep(i);
		oscR[i] = new HOscillator().range(-360, 360).speed(0.05).freq(3).currentStep(i);
		oscZ[i] = new HOscillator().range(-1260, 140).speed(1).freq(1).currentStep(i);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscS[i].run();
		oscR[i].run();
		oscZ[i].run();
		d[i].size( dSize * oscS[i].cur() ).rotation( oscR[i].cur() ).z( oscZ[i].cur() ).draw(this.g);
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
