import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
HBox[]        d     = new HBox[numAssets];
HOscillator[] oscZ  = new HOscillator[numAssets];
HOscillator[] oscRX = new HOscillator[numAssets];
HOscillator[] oscRY = new HOscillator[numAssets];
HOscillator[] oscRZ = new HOscillator[numAssets];

// 10 x 10 grid / wider than the stage because the boxes are pushed back on z
HGridLayout   layout = new HGridLayout().startX(-180).startY(-180).spacing(140, 140).cols(10);

float         orbitRadius = 1400;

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

		int _size = 35 + ( (int)random(3)*70 );
		int _z    = (int)random(-400, 0);

		oscZ[i] = new HOscillator().relativeVal(_z).range(-300, 300).speed(1).freq(3).currentStep(i*2);

		// every box now has its own rotation oscillators / currentStep(i) starts each one a step further along the wave
		oscRX[i] = new HOscillator().range(-180, 180).speed(0.1).freq(5).currentStep(i);
		oscRY[i] = new HOscillator().range(-360, 360).speed(0.1).freq(5).currentStep(i);
		oscRZ[i] = new HOscillator().range(-90, 90).speed(0.1).freq(5).currentStep(i);

		d[i] = new HBox();
		d[i].noStroke().size(_size).loc(pt.x, pt.y, _z);
	}
}

void draw() {
	background(clrBg);

	pointLight(255,  51,   0,      0, h, -300); // orange
	pointLight(0,   149, 168, stageW, h, -300); // teal
	pointLight(255, 204,   0,      w, h, -400); // yellow

	// move the camera on a circle around the scene / it always looks at the center of the stage

	float _x = cos( radians(frameCount) ) * orbitRadius;
	float _z = sin( radians(frameCount) ) * orbitRadius;

	camera(
		_x, 0, _z,
		w, h, 0,
		0, -1, 0
	);

	for (int i = 0; i < numAssets; ++i) {
		oscZ[i].run();
		oscRX[i].run();
		oscRY[i].run();
		oscRZ[i].run();

		d[i].z( oscZ[i].cur() ).rotationX( oscRX[i].cur() ).rotationY( oscRY[i].cur() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
	}

	// put the camera back where Processing starts it / so the helper lines stay still
	camera();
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
