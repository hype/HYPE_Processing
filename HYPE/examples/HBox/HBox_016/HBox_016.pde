import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
HBox[]        d    = new HBox[numAssets];
HOscillator[] oscZ = new HOscillator[numAssets];

// 10 x 10 grid / wider than the stage because the boxes are pushed back on z
HGridLayout   layout = new HGridLayout().startX(-180).startY(-180).spacing(140, 140).cols(10);

// one set of rotation oscillators turns every box the same way
HOscillator   oscRX = new HOscillator().range(-180, 180).speed(0.1).freq(5);
HOscillator   oscRY = new HOscillator().range(-360, 360).speed(0.1).freq(5);
HOscillator   oscRZ = new HOscillator().range(-90, 90).speed(0.1).freq(5);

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

		// one of three sizes / 35, 105 or 175
		int _size = 35 + ( (int)random(3)*70 );
		int _z    = (int)random(-400, 0);

		// relativeVal() adds the box's own starting z to the wave / every box swings around its own depth
		oscZ[i] = new HOscillator().relativeVal(_z).range(-300, 300).speed(1).freq(3).currentStep(i*2);

		d[i] = new HBox();
		d[i].noStroke().size(_size).loc(pt.x, pt.y, _z);
	}
}

void draw() {
	background(clrBg);

	pointLight(255,  51,   0,      0, h, -300); // orange
	pointLight(0,   149, 168, stageW, h, -300); // teal
	pointLight(255, 204,   0,      w, h, -400); // yellow

	oscRX.run();
	oscRY.run();
	oscRZ.run();

	for (int i = 0; i < numAssets; ++i) {
		oscZ[i].run();
		d[i].z( oscZ[i].cur() ).rotationX( oscRX.cur() ).rotationY( oscRY.cur() ).rotationZ( oscRZ.cur() ).draw(this.g);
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
