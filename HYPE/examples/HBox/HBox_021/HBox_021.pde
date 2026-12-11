import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HPixelColorist;
import hype.extended.layout.HGridLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            gridCols  = 5;
int            gridRows  = 5;
int            gridDepth = 5;
int            numAssets = gridCols * gridRows * gridDepth;
HBox[]         d     = new HBox[numAssets];
HOscillator[]  oscRX = new HOscillator[numAssets];
HOscillator[]  oscRY = new HOscillator[numAssets];
HOscillator[]  oscRZ = new HOscillator[numAssets];
HOscillator[]  oscC  = new HOscillator[numAssets];

// a 5 x 5 x 5 cube of points around (0,0,0) / once 25 points fill a layer the next layer starts 400 further on z
HGridLayout    layout = new HGridLayout().startX(-400).startY(-400).startZ(-400).spacing(400, 400, 400).cols(gridCols).rows(gridRows);

// COLOR

PImage         i1, i2;
HPixelColorist colors;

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

	// this time the color strip is only read / it is not drawn

	i1     = loadImage(pathToData + "color.png");
	colors = new HPixelColorist(i1);

	// load the texture once / all 125 boxes share it

	i2 = loadImage(pathToData + "tex_00.png");

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		oscRX[i] = new HOscillator().range(-360, 360).speed(0.1).freq(1).currentStep(i*0.25);
		oscRY[i] = new HOscillator().range(-360, 360).speed(0.2).freq(1).currentStep(i*0.25);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.3).freq(1).currentStep(i*0.25);
		oscC[i]  = new HOscillator().range(0, i1.width).speed(1).freq(1).currentStep(i*2);

		d[i] = new HBox();
		d[i].texture(i2);
		d[i].strokeWeight(2).stroke(#000000, 225).fill(#FFFFFF, 225).size(200).loc(pt.x, pt.y, pt.z);
	}
}

void draw() {
	background(clrBg);

	lights();

	push();
		// the cube is built around (0,0,0) / move it to the center of the stage and turn it a degree every frame

		translate(w, h, -200);
		rotateY( radians(frameCount) );

		for (int i = 0; i < numAssets; ++i) {
			oscRX[i].run();
			oscRY[i].run();
			oscRZ[i].run();
			oscC[i].run();

			float _x = constrain( oscC[i].cur(), 0, i1.width-1 );

			d[i].fill( colors.getColor(_x, 0) ).rotationX( oscRX[i].cur() ).rotationY( oscRY[i].cur() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
		}
	pop();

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
