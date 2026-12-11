import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #111111;

// **************************************************

int           numAssets = 400;
int           dSize = 105;
HPath[]       d = new HPath[numAssets];
HOscillator[] oscX = new HOscillator[numAssets];
HOscillator[] oscY = new HOscillator[numAssets];
HOscillator[] oscR = new HOscillator[numAssets];
HOscillator[] oscS = new HOscillator[numAssets];
HGridLayout   layout = new HGridLayout().startLoc(0, stageH/2).spacing(2.8, 0).cols(numAssets);
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HCanvas       canvas;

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

	canvas = new HCanvas(P3D).autoClear(false).fade(10);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HPath();
		d[i].star(5, 0.4, -90).size(dSize).anchor(0, dSize).noStroke().fill( colors.getColor(i*100), 3 ).loc(pt.x, pt.y);
		canvas.add(d[i]);

		oscX[i] = new HOscillator().relativeVal(pt.x).range(-840, 420).speed(0.3).freq(0.5).currentStep(i);
		oscY[i] = new HOscillator().relativeVal(pt.y).range(-420, 420).speed(0.2).freq(0.7).currentStep(i);
		oscR[i] = new HOscillator().range(0, 360).speed(0.7).freq(2).currentStep(i);
		oscS[i] = new HOscillator().range(0.5, 4).speed(0.3).freq(5).currentStep(i);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscX[i].run();
		oscY[i].run();
		oscR[i].run();
		oscS[i].run();
		d[i].loc( oscX[i].cur(), oscY[i].cur() ).rotation( oscR[i].cur() ).size(dSize).scale( oscS[i].cur() );
	}

	canvas.draw(this.g);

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
