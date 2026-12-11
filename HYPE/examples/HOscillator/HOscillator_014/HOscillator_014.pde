import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
int           boxSize = 210;
HBox[]        d = new HBox[numAssets];
HOscillator[] oscRX = new HOscillator[numAssets];
HOscillator[] oscRY = new HOscillator[numAssets];
HOscillator[] oscRZ = new HOscillator[numAssets];
HGridLayout   layout = new HGridLayout().startX(-175).startY(-175).spacing(140, 140).cols(10);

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

		d[i] = new HBox();
		d[i].depth(boxSize).width(boxSize).height(boxSize).noStroke().loc(pt.x, pt.y, -700);

		oscRX[i] = new HOscillator().range(-180, 180).speed(0.3).freq(1).currentStep(i*2);
		oscRY[i] = new HOscillator().range(-180, 180).speed(0.3).freq(1).currentStep(i*2);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.5).freq(1).currentStep(i*2);
	}
}

void draw() {
	background(clrBg);

	pointLight(255, 51, 0, 0, h, -420);       // orange
	pointLight(0, 149, 168, stageW, h, -420); // teal
	pointLight(255, 204, 0, w, h, -560);      // yellow

	for (int i = 0; i < numAssets; ++i) {
		oscRX[i].run();
		oscRY[i].run();
		oscRZ[i].run();
		d[i].rotationX( oscRX[i].cur() ).rotationY( oscRY[i].cur() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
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
