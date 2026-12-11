import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HPolarLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #000000;

// **************************************************

int           numAssets = 600;
HBox[]        d = new HBox[numAssets];
int           dSize = 84;
HPolarLayout  layout = new HPolarLayout().length(0.98).angleStepDeg(5.73).startLoc(stageW/2, stageH/2);
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #CCCCCC, #999999, #666666, #4D4D4D, #333333, #242424, #202020, #111111, #080808, #000000);
float         ranSeedNum = 1;

// **************************************************

HOscillator[] oscZ  = new HOscillator[numAssets];          // z position
HOscillator[] oscRX = new HOscillator[numAssets];          // rotation x
HOscillator[] oscRY = new HOscillator[numAssets];          // rotation y
HOscillator[] oscRZ = new HOscillator[numAssets];          // rotation z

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
		d[i].size(dSize).noStroke().loc(pt.x, pt.y);

		oscZ[i]  = new HOscillator().range(-1260, 140).speed(1).freq(1).currentStep(i);
		oscRX[i] = new HOscillator().range(-360, 360).speed(0.3).freq(1).currentStep(i*2);
		oscRY[i] = new HOscillator().range(-360, 360).speed(0.3).freq(1).currentStep(i*2);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.05).freq(3).currentStep(i);
	}
}

void draw() {
	background(clrBg);
	lights();

	for (int i = 0; i < numAssets; ++i) {
		oscZ[i].run();
		oscRX[i].run();
		oscRY[i].run();
		oscRZ[i].run();

		d[i].fill( colors.getColor(i * (int)ranSeedNum) ); // getColor(seed) / the same seed always picks the same color
		d[i].z( oscZ[i].cur() ).rotationX( oscRX[i].cur() ).rotationY( oscRY[i].cur() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
	}

	ranSeedNum += 0.5;
	if (ranSeedNum > 300) ranSeedNum = 1;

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
