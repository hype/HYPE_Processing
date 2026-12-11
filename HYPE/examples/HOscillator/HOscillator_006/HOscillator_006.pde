import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 320;
HRect[]       d = new HRect[numAssets];
HOscillator[] oscY = new HOscillator[numAssets];
HOscillator[] oscR = new HOscillator[numAssets];
HOscillator[] oscH = new HOscillator[numAssets];
HGridLayout   layout = new HGridLayout().startLoc(0, stageH/2).spacing(2.8, 0).cols(numAssets);
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

		d[i] = new HRect(6);
		d[i].rounding(4).anchorAt(H.CENTER).noStroke().fill( colors.getColor(i*100) ).loc(pt.x, pt.y);

		oscY[i] = new HOscillator().relativeVal(pt.y).range(-280, 280).speed(2).freq(0.5).currentStep(i);
		oscR[i] = new HOscillator().range(-180, 180).speed(1).freq(0.5).currentStep(i);
		oscH[i] = new HOscillator().range(6, 280).speed(2).freq(1).currentStep(i);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscY[i].run();
		oscR[i].run();
		oscH[i].run();
		d[i].y( oscY[i].cur() ).rotation( oscR[i].cur() ).height( oscH[i].cur() ).draw(this.g);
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
