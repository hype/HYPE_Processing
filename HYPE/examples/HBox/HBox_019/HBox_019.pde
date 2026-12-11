import hype.*;
import hype.extended.behavior.HOscillator;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int           numAssets = 25;
int           dSize     = 500;
HBox[]        d     = new HBox[numAssets];
HOscillator[] oscRX = new HOscillator[numAssets];
HOscillator[] oscRY = new HOscillator[numAssets];
HOscillator[] oscRZ = new HOscillator[numAssets];
HOscillator[] oscS  = new HOscillator[numAssets];
PImage[]      tex   = new PImage[6];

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

	// load the six images once / every box shares them

	for (int i = 0; i < tex.length; ++i) {
		tex[i] = loadImage(pathToData + "tex_0" + (i+1) + ".png");
	}

	for (int i = 0; i < numAssets; ++i) {
		// currentStep(i) puts every box a step further along the same waves / the boxes fan out
		oscRX[i] = new HOscillator().range(-360, 360).speed(0.1).freq(1).currentStep(i);
		oscRY[i] = new HOscillator().range(-360, 360).speed(0.2).freq(1).currentStep(i);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.3).freq(1).currentStep(i);
		oscS[i]  = new HOscillator().range(0.5, 1.0).speed(1).freq(2).currentStep(i);

		d[i] = new HBox();
		d[i].textureFront(tex[0]).textureBack(tex[1]).textureTop(tex[2]).textureBottom(tex[3]).textureLeft(tex[4]).textureRight(tex[5]);
		d[i].strokeWeight(2).stroke(#000000, 225).fill(#FFFFFF, 225).size(dSize).loc(w, h, -500);
	}
}

void draw() {
	background(clrBg);

	lights();

	for (int i = 0; i < numAssets; ++i) {
		oscRX[i].run();
		oscRY[i].run();
		oscRZ[i].run();
		oscS[i].run();

		// size() sets the box from dSize every frame / scale() would multiply the size it already has
		d[i].size( dSize * oscS[i].cur() ).rotationX( oscRX[i].cur() ).rotationY( oscRY[i].cur() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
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
